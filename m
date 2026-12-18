Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22A5A606A683
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nanPW/pv
Received: by kanga.kvack.org (Postfix)
	id 99D466B05D2; Fri, 18 Dec 2026 03:24:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94E156B06E9; Fri, 18 Dec 2026 03:24:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 815436B06EA; Fri, 18 Dec 2026 03:24:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CC1116B05D2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:24:07 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 423C91A0686
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:24:07 +0000 (UTC)
X-FDA: 85556416134.21.83D2702
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by imf30.hostedemail.com (Postfix) with ESMTP id D896380002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:24:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b="nanPW/pv";
	spf=pass (imf30.hostedemail.com: domain of jthomasp@qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=jthomasp@qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797582245;
	b=W3Lyyw8cTh3MaiC6iW4kvWqoBelUUblE0N+xuiN/xM4XCSkD37CFZEjj8VbXRsOQkLgGHU
	MCDbHuxDmjXT4Sv5/lx7OjAqzf+3wjn+dsWEKplC7M6SsMtbIj12SAaHciAaz59i1OXKYY
	WKc+lSP7ziv+n4BrKUjuyca5nBizoAA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797582245;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=X9Pm4oDRre47NXpeQNAMVDBqUa/doerBhEs3uI08hVk=;
	b=30WJmfUjMHKJ7PmU+TzTyBO3eTHLyyF9nOYxTwoJIBp1DwUYTcl3jucTtmQGt912HMgdj0
	ScrUkaz950XnKlSlEzb4kPqTlERQdF9yBYZroFMLvKuVHjf17xCsOlv3zo2Wspjc5mivlD
	t6WS7OHD5IZryIk2rTjjpnVDGnoDMGM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b="nanPW/pv";
	spf=pass (imf30.hostedemail.com: domain of jthomasp@qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=jthomasp@qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8nA2015403;
	Fri, 18 Dec 2026 08:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X9Pm4oDRre47NXpeQNAMVDBqUa/doerBhEs
	3uI08hVk=; b=nanPW/pvv1E5X4rxanZlGnEe1mkpGI4mhmRnS1WQ5ww9E8p7sjb
	Cqx6fbOfe82k+4F396ySRShvDSbP04h3b5GOOaESXLTj/xh6SZZYYd+la1Wik0iY
	MnOhIyrm/goWA72EGgIZiUO0JxRF3PS6g0nIB4gfZQQfvjfiy3GnF7pe0iMBRfzF
	8nd15IhTjvkTBDdPuW24Tv1WfuzR15S+F/yfgqvysFT5oZRNaS7vEXjb2eiIozCC
	gLd2XX96dN99BgzJUEEsW6MZwMepvBin14yKuGiF/5qREg2+Se/014oOejQsvW4n
	dtERyLWOkVfLMy9por0LOsD5zuhvxX755Wg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaq0m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:50 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8NlWT4020366;
	Fri, 18 Dec 2026 08:23:47 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-jthomasp-hyd.qualcomm.com [10.147.253.101])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BI8NlBG4020354
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:47 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4845913)
	id 9FBC82254C; Fri, 18 Dec 2026 13:53:47 +0530 (+0530)
From: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
To: gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, liam@infradead.org, vbabka@kernel.org,
        peterz@infradead.org, prostitisgabriel@gmail.com,
        Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
Subject: [PATCH v2 0/2] USB FunctionFS: defer mm teardown during AIO completion
Date: Fri, 18 Dec 2026 13:53:38 +0530
Message-ID: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ed96 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=BMSjmXE9UNvTtHjolUUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0Q/EDEFEMjum
 HnW4AgzxMXSvbVfg5ItZJtSnOJVUGBy50SXpK4E5kPYRBLQNNVpwc9f7EO2TYaD/jtLXsBGUGvV
 OJe0CV27yTkpy/9g1/2pIFRk8YkaELA=
X-Proofpoint-GUID: WGIaX6-L7b5UzqjM-ua7YR8j_Lrp8-qV
X-Proofpoint-ORIG-GUID: WGIaX6-L7b5UzqjM-ua7YR8j_Lrp8-qV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX9uaMp5+Cd2M8
 UWSlvfZJdEwHVpFDhGWEnPc5/ydwuslcSP1XH2BccceMP0V/pufaAqMH+hhNjgBv1sHmINnHIgs
 cHaOXPKURD81bXxk61uSxZvi7Ne7dEf1sxTtxE850YE5IxCDvkTGZtTh4UjgIZQ0nIw9E8X3Rsk
 zP/M4bi5LKzffV7hoJgasuJ9+tucbxegJl3qwJpvxBGPvCRqycdMvSPTjvKBDzZ7R8wXjg8cqcm
 PIVo6xp2AErRVFe/2SlhF1EaaqhKRPgW6VLzKrbEIzJiCpes0df7jOKSt6pjhTJoarIsoGEKygL
 ddwx9VgkFvURP4AwkcVVHH51nPDf2N6Uljv/Xj7PYW93CjCD2by+aHH2g2VWxEPfB/dHd/NVHAU
 DpF8fVs67G7Whi4jG+rd8WcwRMB+WjeaOfgqYaKOYxGeTifk2H8Z8R0A8a/TcNSe+dAMk7eNSZc
 ZUVqLvMC6xRqk6o99Bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033
X-Stat-Signature: xeytkgtbfg65fb4y8fyko8wkbkkxz4up
X-Rspam-User:
X-Rspamd-Queue-Id: D896380002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797582244-557184
X-HE-Meta: U2FsdGVkX18HH5fMfnpwAlzeQca+HMXUZlK86DrP60heST57Fx5Z4LvfQNITwTlAM9KZavhKm8MNxxC98ObsHKlgt3PqmJzBzIW53wU5pQjzFMLmhUgWNsz55VdpP/wPAu82x6l6Y0SzvFa33nN7ZwnGtgx+71trTLdbCEhh8lL7w+nKn1ABrvXvOMRucotgLK/ZsrDN0zavvlRWFZn/0kA0H5G5x9edhLPQxRNIMNRppCjT32cFALDKnasShN4O4BkniB9Sdg9qrqTVGSRkJ9LjmCpn1mtYlM+Wp7WxjunmsCy1Ofa2m6oC871q1nPmrGjSMkshlqpdJ/+P4yw5h9dEDlQgNvmFcQvdBp6aNX44vd/JqfLHw1zJUZZF1blyvgZE5sdtQHUu6fSrmnfSm0REax3bM/fHus5V1kNtyqNXWl705X1vareTwnh2wUt8JQuIppWzpeCiFTtp/WTZ7poWtHpIff4ROXVXaOdg/0oKUt2U25QVfophVg+6AcyiqRTHV02pRpjqYl8tzkAE3kozDJ+Ae06WtRyckX/lmQd5TDbOAn2JoEJ3bORr0pGGCt8tmqN2+Mr0nqWKAv9ZAqMfW99QfPsByFaaL2DvDcuezc6wzPKxB2DHq6uX5gda+V7i/sjWtPs+UwOAIiNKSLWJ4gWs0fN9eIox++Y+7SMm+/ZhKLOAV9LeKZ4LVSQr7dnD7S6hTcc7S3XpO0BbAHk+2tLf5+L43d5P1L0MzZ4xUWLqst7RyXC+EXEZjtqhWem0d9AYlrlsJ+ZjGpZIS8sV1jetXP8nrBrF+yqAF1TT12MjqzxVNAItUMa2OhL2KF40Kjl6eFbFkTi9k8C+3ZONQ7YIG2G1YpWrwMS2IFlBKQjE1gnSXzJYZcPWMCnpq2q2cA1TyU1rfGy0hVYIpkZLN0k78zs3jIQpFx32P8Q8cp0YDSZHggIWiJHdJ8rwFUTCGPH4WcgWCH+7Fps
 Hef5ZDAl
 yYjgGIVt6cAApUQmMOAjmwCQhTJy0aZjg70Q+OysQq7ewdAFQphe4kYO6UWuCwjDi668/Ovz+DtOpzq2vjEbZlq95VEEigVmfclcqAB3Y+/h8o3REgICDxE5vuTj9NugLYslTSJe95Sqjw1fLhDi4k1MmvDnzXkUSHFWTWZkK1fhrkRZHhrimhcOOnGIJHoN7O+rlVH3sQFbUdMpojzSN165QHJVfrYyckE9DQID2BbTs+NLM/CGUKn/RMAKk4uRiOsNVHhGgp35DZaNnRIrmTWceoELYQiziVf8FL3jIX/HMPO/Fn8JvnEbSrEVp6PvOKTe9idt8q55gEXP5NcX7cE6X29ZmLPgpDz+fepG944IQJSpxDd6AEFFNkrNlizI15XxvxrwoBJTvvoDo+2McfLRN+MsPxrHsWRJsaVibcJRUUV2dOQnH3SdkjzavoGAYCuHP9R7FtnaFJfoQSYUKFH1oTGgPwLx5Slrfz7ltzSOjRyGTIgNZSAyM1SBD4g5JQ6DstJXl4xs3kxZrxdreAu4AmxUZp9jEj9iFllk5jXowDSWJrNWYn/V3MXVgUThOEqBwzDyk0ANPv7RkWC3Bn3hz6PpayxPwhwO6DHEA5OScTFR8rg9mJYAC7Efv+vOPRtV25WcDeb569+X+3h17H8ZuCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FunctionFS handles asynchronous USB I/O completions through
ffs_user_copy_worker(). During gadget teardown, the worker may
release the final active mm reference using mmput(), which can
synchronously enter exit_aio() and wait for outstanding AIO
completion work.

If those completions depend on the same ordered FunctionFS
workqueue, the worker may become blocked, preventing
ffs_func_unbind() from draining the workqueue and completing
gadget teardown.

This series addresses the potential deadlock by deferring final
memory teardown through mmput_async().

The first patch makes mmput_async() available on NOMMU
configurations, since FunctionFS does not depend on CONFIG_MMU.
The second patch replaces mmput() with mmput_async() in the
FunctionFS completion worker.

Changes since v1:
- Make mmput_async() available on NOMMU configurations.
- Add the missing Fixes trailer.
- Split the changes into separate MM and FunctionFS patches.
- Validate ARM NOMMU compilation with CONFIG_MMU=n and
  CONFIG_USB_FUNCTIONFS=y.

Validation:
- kernel/fork.o: compiled successfully on ARM NOMMU.
- drivers/usb/gadget/function/f_fs.o: compiled successfully
  with the updated FunctionFS code on ARM NOMMU.
- checkpatch.pl --strict: 0 errors, 0 warnings.
- Runtime reboot stress validation remains pending.

Link to v1:
https://lore.kernel.org/linux-usb/20261217084715.2146163-1-jeff.pampackal@oss.qualcomm.com/T/#u


Jeff Thomas Pampackal (2):
  mm: make mmput_async() available without MMU
  usb: gadget: f_fs: defer mm teardown during AIO completion

 drivers/usb/gadget/function/f_fs.c | 2 +-
 include/linux/sched/mm.h           | 2 --
 kernel/fork.c                      | 2 --
 3 files changed, 1 insertion(+), 5 deletions(-)

-- 
2.43.0


