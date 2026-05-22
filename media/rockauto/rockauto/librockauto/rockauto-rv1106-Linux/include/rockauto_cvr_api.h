/****************************************************************************
 *
 *    Copyright (c) 2023 by Rockchip Corp.  All rights reserved.
 *
 *    The material in this file is confidential and contains trade secrets
 *    of Rockchip Corporation. This is proprietary information owned by
 *    Rockchip Corporation. No part of this work may be disclosed,
 *    reproduced, copied, transmitted, or used in any way for any purpose,
 *    without the express written permission of Rockchip Corporation.
 *
 *****************************************************************************/

#ifndef __ROCKAUTO_CVR_API_H__
#define __ROCKAUTO_CVR_API_H__

#include "rockauto_common.h"

#ifdef __cplusplus
extern "C" {
#endif

/* ---------------------------规则配置----------------------------------- */

#define ROCKCVR_MAX_PERSON_NUM (128) /* 场景最大PERSON目标个数 */
#define ROCKCVR_MAX_CAR_NUM (128)    /* 场景最大Car目标个数 */

/* 单个person/非机动车检测结果信息 */
typedef struct
{
    uint32_t objId;     /* 目标ID[0,2^32) */
    uint8_t safe_level; /* 安全等级，0为安全，1为过近，2为碰撞 */
    uint32_t score;     /* 目标检测分数 [1-100] */
    int16_t left;
    int16_t top;
    int16_t right;
    int16_t bottom;
    float distance; /*与摄像头位置的距离*/
    float undistortPoints_x;/*畸形校正后的x*/
} RockAutoPersonInfo;

/* person/非机动车检测结果全部信息 */
typedef struct
{
    uint32_t objNum;                                       /* 目标个数 */
    RockAutoPersonInfo personInfo[ROCKCVR_MAX_PERSON_NUM]; /* 行人/非机动车检测信息 */
} RockAutoObjectPerson_result;                              /*非机动车也归到行人*/

/* 单个机动车检测结果信息 */
typedef struct
{
    uint32_t objId;     /* 目标ID[0,2^32) */
    uint8_t safe_level; /* 安全等级，0为安全，1为过近，2为碰撞 */
    uint32_t score;     /* 目标检测分数 [1-100] */
    int16_t left;
    int16_t top;
    int16_t right;
    int16_t bottom;
    float distance; /*与摄像头位置的距离*/
    float undistortPoints_x;/*畸形校正后的x*/
} RockAutoCarInfo;

/* 机动车检测结果全部信息 */
typedef struct
{
    uint32_t objNum;                              /* 目标个数 */
    RockAutoCarInfo carInfo[ROCKCVR_MAX_CAR_NUM]; /* 机动车检测信息 */
} RockAutoObjectCar_result;

/* 单个车道检测结果信息 */
typedef struct
{
    float conf; /* 目标检测置信度 */
    float LeastSquares_para[3]; /*二阶最小二乘3个参数 para[0]*x*x+para[1]*x+para[2] */
} RockAutoCvrLaneInfo;

/* 车道检测结果全部信息 */
typedef struct
{
    RockAutoCvrLaneInfo autoLaneInfo[4];
} RockAutoCvrLaneResult;

typedef struct
{
    uint32_t frameId;     /* 输入图像帧ID */
    uint32_t channelId;   /* 通道号 */
    RockAutoImage frame;  /* 对应的输入图像帧 */
    uint8_t person_alert; /* 行人告警标志,0为安全，1为过近，2为碰撞 */
    uint8_t near_alert;   /* 距离过近告警标志, 0为安全，1为过近*/
    uint8_t crash_alert;  /* 碰撞告警标志 ,0为安全，1为碰撞*/
    uint8_t deviation_alert; /* 车道偏离告警标志,0为安全，1为偏离 */
    RockAutoObjectPerson_result person_result;
    RockAutoObjectCar_result car_result;
    RockAutoCvrLaneResult auto_lane_result;
} RockAutoCvrDetResult;

/* cvr目标类型  */
typedef enum {
    ROCKCVR_CLS_PERSON = 0,
    ROCKCVR_CLS_MOTOR = 1, 
    ROCKCVR_CLS_CAR = 2,
    ROCKCVR_CLS_BUS = 3,
    ROCKCVR_CLS_TRUCK = 4,
    ROCKCVR_CLS_BIKE = 5,
    ROCKCVR_CLS_LIGHT = 6,
    ROCKCVR_CLS_SIGN = 7
} ROCKCvrObjClass;

typedef struct
{
    uint16_t video_frame_fps;                // 模型检测帧率
    uint16_t video_frame_width;              // 视频宽度
    uint16_t video_frame_height;             // 视频高度
    uint16_t auto_lane_det_enble;              // 车道线模型使能
    uint16_t line_alert_x_left;              // 车道偏离，报警线x左点坐标,(默认前车轮位置)，注意调整设备的角度使报警线的y轴与车辆雨刮器持平
    uint16_t line_alert_x_right;             // 车道偏离，报警线x右点坐标，可调成灵敏度百分比模式，加中线位置
    float cam_h;                             // 相机到地面的高
    float cam_alpha;                         // 相机alpha
    float cam_nosewheel_dis;                 // 相机到前轮保险杠距离
    float intrinsics_origin_matrix[4];       // 相机原始内参，未畸形校正
    float intrinsics_calibration_matrix[4];  // 相机畸形校正后相机内参
    float crash_reaction_time;               // 前车碰撞反应时间     （默认0.8s）
    float near_reaction_time;                // 前车距离过近反应时间  （默认1.4s）
    float alert_width;                       // 碰撞和距离过近的报警宽度(默认3m）
} RockAutoCvrInitParams;

typedef void (*ROCKAUTO_CVR_ResultCallback)(const RockAutoCvrDetResult* result, const RockAutoExecuteStatus status,
                                            void* userdata);

/**
 * @brief 初始化
 *
 * @param handle [INOUT] 初始化完成的handle
 * @param initParams [IN] 初始化参数
 * @param callback [IN] 回调函数
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_CVR_Init(RockAutoHandle handle, RockAutoCvrInitParams* initParams,
                                  const ROCKAUTO_CVR_ResultCallback callback);

/**
 * @brief 销毁
 *
 * @param handle [IN] handle
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_CVR_Release(RockAutoHandle handle);

#ifdef __cplusplus
}
#endif /* end of __cplusplus */

#endif /* end of #ifndef __ROCKCVR_DETECT_API_H__ */
