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

#ifndef __ROCKAUTO_COMMON_H__
#define __ROCKAUTO_COMMON_H__

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/********************************************************************/
/*                             宏定义                                */
/********************************************************************/

#define ROCKAUTO_AREA_POINT_NUM_MAX (6) /* 最大区域点数 */

#define ROCKAUTO_AREA_NUM_MAX (16)      /* 最大检测和屏蔽区域数 */

#define ROCKAUTO_RATIO_PIXEL_CONVERT(base, x) (((x) * (base)) / 10000) /* 万分比到像素的转换 */

#define ROCKAUTO_MAX_OBJ_NUM (128) /* 场景最大目标个数 */

#define ROCKAUTO_PATH_LENGTH (128) /* 文件路径字符串长度 */

/********************************************************************/
/*                          枚举定义                                 */
/********************************************************************/

/* 日志打印级别 */
typedef enum {
    ROCKAUTO_LOG_ERROR = 0, /* Error级别 */
    ROCKAUTO_LOG_WARN = 1,  /* Warn级别 */
    ROCKAUTO_LOG_DEBUG = 2, /* Debug级别 */
    ROCKAUTO_LOG_INFO = 3,  /* Info级别 */
    ROCKAUTO_LOG_TRACE = 4  /* Trace级别 */
} RockAutoLogLevel;

/* 函数返回错误码 */
typedef enum {
    ROCKAUTO_RET_SUCCESS = 0,         /* 成功 */
    ROCKAUTO_RET_FAIL = -1,           /* 失败 */
    ROCKAUTO_RET_NULL_PTR = -2,       /* 空指针 */
    ROCKAUTO_RET_INVALID_HANDLE = -3, /* 无效句柄 */
    ROCKAUTO_RET_LICENSE_ERROR = -4,  /* License错误 */
    ROCKAUTO_RET_UNSUPPORTED = -5,    /* 不支持 */
    ROCKAUTO_RET_STREAM_SWITCH = -6,  /* 码流切换 */
    ROCKAUTO_RET_BUFFER_FULL = -7,    /* 缓存区域满 */
} RockAutoRetCode;

/* 图像像素格式 */
typedef enum {
    ROCKAUTO_IMAGE_FORMAT_GRAY8 = 0,     /* Gray8 */
    ROCKAUTO_IMAGE_FORMAT_RGB888,        /* RGB888 */
    ROCKAUTO_IMAGE_FORMAT_BGR888,        /* BGR888 */
    ROCKAUTO_IMAGE_FORMAT_RGBA8888,      /* RGBA8888 */
    ROCKAUTO_IMAGE_FORMAT_BGRA8888,      /* BGRA8888 */
    ROCKAUTO_IMAGE_FORMAT_YUV420P_YU12,  /* YUV420P YU12 */
    ROCKAUTO_IMAGE_FORMAT_YUV420P_YV12,  /* YUV420P YV12 */
    ROCKAUTO_IMAGE_FORMAT_YUV420SP_NV12, /* YUV420SP NV12 */
    ROCKAUTO_IMAGE_FORMAT_YUV420SP_NV21, /* YUV420SP NV21 */
    ROCKAUTO_IMAGE_FORMAT_JPEG,          /* JPEG(输入图像不支持该格式) */
} RockAutoImageFormat;

/**
 * 输入图像的旋转模式
 */
typedef enum {
    ROCKAUTO_IMAGE_TRANSFORM_NONE = 0x00,       /* 正常 */
    ROCKAUTO_IMAGE_TRANSFORM_FLIP_H = 0x01,     /* 水平翻转 */
    ROCKAUTO_IMAGE_TRANSFORM_FLIP_V = 0x02,     /* 垂直翻转 */
    ROCKAUTO_IMAGE_TRANSFORM_ROTATE_90 = 0x04,  /* 顺时针90度 */
    ROCKAUTO_IMAGE_TRANSFORM_ROTATE_180 = 0x03, /* 顺时针180度 */
    ROCKAUTO_IMAGE_TRANSFORM_ROTATE_270 = 0x07, /* 顺时针270度 */
} RockAutoImageTransform;

/**
 * 内存类型
 */
typedef enum {
    ROCKAUTO_MEM_TYPE_CPU = 0, /* 虚拟地址内存 */
    ROCKAUTO_MEM_TYPE_DMA = 1  /* DMA BUF内存 */
} RockAutoMemType;

/* 执行回调结果状态码 */
typedef enum {
    ROCKAUTO_SUCCESS = 0,            /* 运行结果正常   */
    ROCKAUTO_UNKNOWN = 1,            /* 错误类型未知   */
    ROCKAUTO_NULL_PTR = 2,           /* 操作空指针     */
    ROCKAUTO_ALLOC_FAILED = 3,       /* 申请空间失败   */
    ROCKAUTO_INVALID_INPUT = 4,      /* 无效的输入     */
    ROCKAUTO_EXECUTE_FAILED = 6,     /* 内部执行错误   */
    ROCKAUTO_NOT_CONFIGURED = 7,     /* 未配置的类型   */
    ROCKAUTO_NO_CAPACITY = 8,        /* 业务已建满     */
    ROCKAUTO_BUFFER_FULL = 9,        /* 缓存区域满     */
    ROCKAUTO_LICENSE_ERROR = 10,     /* license异常   */
    ROCKAUTO_JPEG_DECODE_ERROR = 11, /* 解码出错       */
    ROCKAUTO_DECODER_EXIT = 12       /* 解码器内部退出  */
} RockAutoExecuteStatus;

/* 工作模式 */
typedef enum {
    ROCKAUTO_MODE_VIDEO = 0,   /* 视频流模式 */
    ROCKAUTO_MODE_PICTURE = 1, /* 图片模式 */
} RockAutoWorkMode;

typedef enum {
    ROCKAUTO_CAMERA_TYPE_ONE = 0,  /* 单摄 */
    ROCKAUTO_CAMERA_TYPE_DUAL = 1, /* 双摄，能够提供RGB和IR两路图像 */
    ROCKAUTO_CAMERA_TYPE_SL = 2,   /* 结构光摄像头，能够提供RGB、IR和Depth三路图像 */
} RockAutoCameraType;

/********************************************************************/
/*                          类型定义                                 */
/********************************************************************/

typedef void* RockAutoHandle;

/********************************************************************/
/*                           结构体                                  */
/********************************************************************/
typedef struct
{
    void* memAddr;    /* 内存地址 */
    uint32_t memSize; /* 内存长度 */
} RockAutoMemInfo;

/* 点坐标 */
typedef struct
{
    int16_t x; /* 横坐标，万分比表示，数值范围0~9999 */
    int16_t y; /* 纵坐标，万分比表示，数值范围0~9999 */
} RockAutoPoint;

/* 区域结构体 */
typedef struct
{
    uint32_t pointNum;                                 /* 点个数 */
    RockAutoPoint points[ROCKAUTO_AREA_POINT_NUM_MAX]; /* 围成区域的所有点坐标 */
} RockAutoArea;

/* 图像信息 */
typedef struct
{
    uint16_t width;                       /* 图像宽度 */
    uint16_t height;                      /* 图像高度 */
    RockAutoImageFormat format;           /* 图像格式 */
    RockAutoImageTransform transformMode; /* 旋转模式 */
} RockAutoImageInfo;

/* 图像 */
typedef struct
{
    uint32_t frameId;       /* 原始采集帧序号 */
    uint32_t channelId;     /* 通道号 */
    RockAutoImageInfo info; /* 图像信息 */
    uint32_t size;          /* 图像数据大小, 图像格式为JPEG时需要 */
    uint8_t* dataAddr;      /* 图像数据地址 */
    uint8_t* dataPhyAddr;   /* 图像数据物理地址 */
    int32_t dataFd;         /* 图像数据DMA buffer fd */
    void* extData;          /* 用户自定义扩展数据 */
} RockAutoImage;

/* 需要释放的帧列表 */
typedef struct
{
    uint32_t channelId;
    uint32_t count;
    RockAutoImage frames[ROCKAUTO_MAX_OBJ_NUM];
} RockAutoReleaseFrames;

/* SDK通用配置 */
typedef struct
{
    RockAutoLogLevel logLevel;            /* 日志等级 */
    char logPath[ROCKAUTO_PATH_LENGTH];   /* 日志输出路径 */
    char modelPath[ROCKAUTO_PATH_LENGTH]; /* 存放算法模型的目录路径 */
    RockAutoMemInfo license;              /* License信息 */
    uint32_t coreMask;                    /* 指定使用哪个NPU核跑(仅RK3588平台有效) */
    uint32_t channelId;                   /* 通道号 */
    RockAutoImageInfo imageInfo;          /* 输入图像信息 */
    RockAutoCameraType cameraType;        /* 摄像头类型 */
} RockAutoInitParam;

typedef struct
{
    float speed;  // 值为0-150km/h,不需要换算成m/s
} RockAutoGpsSpeed;

typedef struct
{
    float IMU_data[9];
} RockAutoImuInfo;

/* 推帧提供的额外信息 */
typedef struct
{
    RockAutoGpsSpeed GpsSpeed; /*gps的信息*/
    RockAutoImuInfo ImuInfo;   /*imu信息*/
} RockAutoFrameExtraInfo;

typedef struct
{
    RockAutoImage rgb;
    RockAutoImage ir;
    RockAutoImage depth;
} RockAutoMultiImage;

/********************************************************************/

/**
 * @brief 帧释放回调函数
 *
 * releaseFrames 释放帧
 * userdata 用户自定义数据
 *
 */
typedef void (*ROCKAUTO_FrameReleaseCallback)(const RockAutoReleaseFrames* releaseFrames, void* userdata);

/**
 * @brief 算法SDK全局初始化配置
 *
 * @param handle [IN] 要初始化的实例句柄
 * @param mode [IN] 工作模式
 * @param param [IN] 初始化参数
 * @param userdata [IN] 用户自定义数据
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_Init(RockAutoHandle* handle, RockAutoWorkMode mode, const RockAutoInitParam* param,
                              void* userdata);

/**
 * @brief 算法SDK全局销毁释放
 *
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_Release(RockAutoHandle handle);

/**
 * @brief 设置帧释放回调
 *
 * @param handle
 * @param callback
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_SetFrameReleaseCallback(RockAutoHandle handle, ROCKAUTO_FrameReleaseCallback callback);

/**
 * @brief 输入图像帧
 *
 * @param handle [IN] handle
 * @param inputImg [IN] 输入图像帧
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_PushFrame(RockAutoHandle handle, const RockAutoImage* inputImg,
                                   RockAutoFrameExtraInfo* extraInfo);

/**
 * @brief 输入图像帧(多摄)
 *
 * @param handle [IN] handle
 * @param inputImg [IN] 输入图像帧
 * @param extraInfo [IN] 额外信息
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_PushFrame2(RockAutoHandle handle, const RockAutoMultiImage* inputImg,
                                    RockAutoFrameExtraInfo* extraInfo);

/**
 * @brief 获取SDK版本号
 *
 * @param maxLen [IN] 版本号buffer大小(存储空间需大于64*char)
 * @param version [INOUT] 版本号buffer地址
 * @return RockAutoRetCode
 */
RockAutoRetCode ROCKAUTO_GetVersion(const uint32_t maxLen, char* version);

#ifdef __cplusplus
}
#endif /* end of __cplusplus */

#endif /* end of #ifndef __ROCKAUTO_COMMON_H__ */
