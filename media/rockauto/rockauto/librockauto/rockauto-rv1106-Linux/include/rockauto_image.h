/****************************************************************************
*
*    Copyright (c) 2022 by Rockchip Corp.  All rights reserved.
*
*    The material in this file is confidential and contains trade secrets
*    of Rockchip Corporation. This is proprietary information owned by
*    Rockchip Corporation. No part of this work may be disclosed,
*    reproduced, copied, transmitted, or used in any way for any purpose,
*    without the express written permission of Rockchip Corporation.
*
*****************************************************************************/

#ifndef __ROCKAUTO_IMAGE_H__
#define __ROCKAUTO_IMAGE_H__

#include "rockauto_common.h"

#ifdef  __cplusplus
extern "C"{
#endif

/**
 * @brief 为图像分配内存
 * 
 * @param img [IN/OUT] 图像(需要设置好width/height/format)
 * @param type [IN] 分配内存类型
 * @return RockAutoRetCode 执行结果
 */
RockAutoRetCode ROCKAUTO_IMAGE_AllocMem(RockAutoImage *img, RockAutoMemType type);

/**
 * @brief 释放图像内存
 * 
 * @param img [IN] 图像
 * @return RockAutoRetCode 执行结果
 */
RockAutoRetCode ROCKAUTO_IMAGE_FreeMem(RockAutoImage *img);

// /**
//  * @brief 图像裁剪
//  * 
//  * @param srcImg [IN] 原图像
//  * @param rect [IN] 裁剪区域
//  * @param alignSize [IN] 裁剪图像对齐
//  * @param cropImg [OUT] 裁剪图像
//  * @return RockAutoRetCode 执行结果
//  */
// RockAutoRetCode ROCKAUTO_IMAGE_Crop(const RockAutoImage *srcImg, const RockAutoRectangle *rect, int alignSize, RockAutoImage *cropImg, RockAutoRectExpandRatio *expand);

/**
 * @brief 图像拷贝(目前只能拷贝虚拟地址内存的图像数据,目标图像用完后需要释放)
 * 
 * @param srcImg [IN] 原图像
 * @param dstImg [OUT] 拷贝图像
 * @return RockAutoRetCode 执行结果
 */
RockAutoRetCode ROCKAUTO_IMAGE_Clone(const RockAutoImage *srcImg, RockAutoImage *dstImg);

/**
 * @brief 释放图像(只能释放虚拟地址内存的图像数据,DMA buffer的不能释放)
 * 
 * @param srcImg [IN] 原图像
 * @return RockAutoRetCode 执行结果
 */
RockAutoRetCode ROCKAUTO_IMAGE_Release(const RockAutoImage *img);

/**
 * @brief 获取图像大小
 * 
 * @param srcImg [IN] 原图像
 * @return int 执行结果
 */
int ROCKAUTO_IMAGE_Get_Size(const RockAutoImage *srcImg);

/**
 * @brief 按设定比例缩放矩形框,缩放后的目标框宽高=原宽高*ratio
 * 
 * @param srcRect [IN] 原矩形框(坐标值范围0~9999)
 * @param ratio [IN] 缩放比例(>0)
 * @return RockAutoRectangle 缩放后的矩形框(坐标值范围0~9999)
 */
// RockAutoRectangle ROCKAUTO_RECT_Scaling(const RockAutoRectangle *srcRect, float ratio);

/**
 * @brief 保存图片
 * 
 * @param path [IN] 保存图片路径，支持jpg和png结尾
 * @param image [IN] 要保存的image对象
 * @return RockAutoRetCode 
 */
RockAutoRetCode ROCKAUTO_IMAGE_Write(const char* path, const RockAutoImage* image);

/**
 * @brief 读取图片
 * 
 * @param path [IN] 读取图片路径，支持jpg和png结尾
 * @param image [OUT] 读取的image对象
 * @return RockAutoRetCode 
 */
RockAutoRetCode ROCKAUTO_IMAGE_Read(const char* path, RockAutoImage* image);

#ifdef  __cplusplus
}
#endif /* end of __cplusplus */

#endif /* end of #ifndef __ROCKAUTO_IMAGE_H__ */
