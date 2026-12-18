Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E7BA606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1cSs9o8
Received: by kanga.kvack.org (Postfix)
	id 1AE6F6B06E9; Fri, 18 Dec 2026 03:24:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1861A6B06EB; Fri, 18 Dec 2026 03:24:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04B0C6B06E9; Fri, 18 Dec 2026 03:24:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CCCA76B06E9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:24:09 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3F9A7A82A7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:24:09 +0000 (UTC)
X-FDA: 85556416218.10.B6333A7
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf15.hostedemail.com (Postfix) with ESMTP id A2984A0003
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:24:06 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=l1cSs9o8;
	spf=pass (imf15.hostedemail.com: domain of jthomasp@qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=jthomasp@qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797582247;
	b=lcMfF84yiIXPfiiEzWBFwHhDiOPl6proLIj7xsjnGc+SRkJCIGcPVZR8etyRnO97uKe5ib
	g/pRPOshFTATL+i/7KWbt47mRuzvCH5k6aJxXY6qdJp4sQ7yjejiybEHBIiKPghPas3mbg
	Re67H/L/5nt3R4k/t7M4TCXCNokoxqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797582247;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D1IK8F+WeVTTciuPygxUTjSItUOwLavZiA9btE7Y/fs=;
	b=rrIfUgB9VruY57ojLv1h68dgfi/mqNqSEtzoiM6ngcX4IP+aOuN+IyomV7eO/2isNBPC/b
	Q/0ulG32tuAHTx8kemGkkqI6S8SoLaLrKhx6F3JBC/5UHMh9KjGxfZ6bMHXVHYixOLvBm3
	XcfEwRHNuEoIiExScGmHphqRBdxxfro=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=l1cSs9o8;
	spf=pass (imf15.hostedemail.com: domain of jthomasp@qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=jthomasp@qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pvij1470315;
	Fri, 18 Dec 2026 08:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=D1IK8F+WeVT
	TciuPygxUTjSItUOwLavZiA9btE7Y/fs=; b=l1cSs9o8cJdy1mF4ALW+qXxZ59d
	dfORUAmerhR3oy50mjgNw29xGiEr2OV/ydZbCvImo5g/KooZ37+805V7bVgz/P8Z
	F2yEQTMCyqAxzs8BZ3j75abLVQS8WCWa4dbhmAOGQGGVqfxHoy660wKY4pDgqJid
	z+TSIzgD/82fSGfIgFvy2ppaaAO0qvbyMrOns1TmMHPke67Auk1iv7Bz0res3dLn
	wGDQWIyy7DZHBmw4lZt9meoX8vkEwC1upm+Npk6VfHtFpwXF6vE51PaxRpMm2x7G
	surJMwpgLbN00sYORAN9g9QusDmaAvJ5HQ/4se6dvo6nvlz65F5bktbEHtg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59aww-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:50 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8Nl9W4020367;
	Fri, 18 Dec 2026 08:23:47 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-jthomasp-hyd.qualcomm.com [10.147.253.101])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BI8Nl2d4020355
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:47 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4845913)
	id A3BB32256D; Fri, 18 Dec 2026 13:53:47 +0530 (+0530)
From: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
To: gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, liam@infradead.org, vbabka@kernel.org,
        peterz@infradead.org, prostitisgabriel@gmail.com,
        Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>,
        stable@vger.kernel.org
Subject: [PATCH v2 2/2] usb: gadget: f_fs: defer mm teardown during AIO completion
Date: Fri, 18 Dec 2026 13:53:40 +0530
Message-ID: <20261218082340.3402819-3-jeff.pampackal@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
References: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX4LAjeEaUcsgx
 GAC0raEZmicckzCo6T6EyqIdKI8Qwi41ZURvgz527ExVBqKbCL0V1k9gZoZtt6K6nXgYQJ34OYc
 c3zFcEFfu47iaNNeraTuleDgDPrO5yXeOrRrs1n3edrXslcIc0mAZ3nWlFHHYPZeeB8PbgegRKA
 OmQ9qJ6+uihHj58FKmzobMOv5nJP4wEgEPvXUDs8aLo7r9iAHpOhUpf9RmToomL8SMmpwU0LQ4x
 prsevnkK1APAyDPqrc1kkCZv4mTRKI+hIzbXZBpp0K4DeBQ2XYtR4edLOa12raXGeL1lYruatWc
 WVqUX4wqi5zavqWXXfaRuVnCnYnv2cD4zAHMtOYKKMfKyDdonqXRrGK7ZQXyBjH0hvxTRyqpdlx
 K0RpJCvHPgvZqAJEIM/aUOACfWg3mhYfercEa7BlUrMaRT5XL3A7avBTNbHceEdmh738EzMnlgG
 ffY4jeTKwgW4Czd+TJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX/YXJ8lzDvRQv
 r+plj3QlVeB5eCMSp+6BoFylaHIEgfhvVOKaucxasuJ2jb4YJbvBkp2Ct/pn28o5cBUSeoJZndp
 8BoSR98EHRG6DxkV1mzGUe8VXzmB+cw=
X-Proofpoint-ORIG-GUID: XNwynRTuJi7t3U2C-qfIEgLrhtMpPS3b
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ed96 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=5IEb50NjEHd_YEL1Ve8A:9
X-Proofpoint-GUID: XNwynRTuJi7t3U2C-qfIEgLrhtMpPS3b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1011 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A2984A0003
X-Rspam-User:
X-Stat-Signature: rttkrmt6qz8oog7jezw584y865zr46oy
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797582246-726497
X-HE-Meta: U2FsdGVkX19m6+h9vZ5MRXOb93dVhX2IN6NEVTtY5rfF4vByFZysXsGZhJ1GO6QL8r8jZRFiM4daL7Fzh9MSEuKA6HCOlOGUgSOWY4My+zX/ENUazEaUVtDXdqtzULBEZHul06cl1tVZP9GXU2pdjhbc2PHzZsd763YcRlFWTH9dZVKLbkT37ZDdhxP1UvtfcLk72ndK7ScdyQB7IBhTb9v1MsLIRxodHgNQn6jWU6DrSnSyEt5AT0GzVythrUJoJXiZO/CwJrtaYSmy4GKGwIc1+FS5G8otUZMSc4XyerN3KBxERjj5iCSJUhcQ5m3M26EZezBe3AOysS2gtMO08lDjoYno9lx2p3jmHspggYn0sqKbHQbCKAqKc0+wYBdQtAWi4rmfIxfNnnDHZbji7ZZ/oUaDKNgStwq+pIpa5uWbLp1qcfSxvf6oOBadTxaEiFIpqXjUTm4JX+4PJLh3Nf30T/N9GoH8P4OPoee146fqGhsJrz5/RbRod2XUUsoyjETt5yX33XhyLDOTu7J2ynTFRwb10UymN8+j4N0g1Axk+p3vuEYZpBz2cuWDtAQMhalD5UjEjfJnw3ZbbhFGSxbjgliIFINNbBXghi3JnwmF47CyKLvj4hGIXVPKox0iUUGr0EGWFaTLtBI/znKZnry9WOJbDeux1eQM8uM8cKbwOJGCZzrl6r4PEgiw24sRUWHzBZq6nPaHKQoYnCkvn56tHfyZuzJ4lEUzQHmXAcUgUYTHUZh4uFm/0bXYo1V2Fok2wTLOMywPPwGBjb4wEHgnzrZl9ZUwEB45t3c19GgIlLysL1a13NSbZvyQCLywaOx+x1yA8Mb8+uucU1IWOg6gTCF7PhZVnwm3G1RE984qMkASeX8niK46lSXq1VDYlVZ3p6KohOFTkPeyDL+Bzg+fHCpxHp+Uxkpgg4I5y1gxyaV7g0DFAzJArhsvJAr7cJxoAYcAq4qcm+P4P+y
 tG1W3C/5
 TQs4Lpyu1Mz3iqnKskgq7NqxGt3NK0gSkn3E0m4flRX48zQS/uRLBCi12vHJmwlE3jKzaTE4GOG5dAKiRlTH+3xm7gMaEZxdjTGLEGRAbaf2mgHY6j7h4yt+cH9AAVTiPyrWocNeRSWHQ3m5cnuyGMhqdYwkk9eSNuaXNJXmjx9GLjNPHP2VeVy+GagUF22gRW7yy6FP0Qlo46IJ9beCGkV2qY8xrJvH/arB7y05FmkxlcyHOTmS+CKA2M+P9Qs9ZOskUKKzZFAUZRb3yMoGAhUIJNDkzkgbn2IptzUFWVJibjkj38u5rJBP5QYxnYgyQxf+I1N+aWzTB6X+czvu2FY3Z16MSG6c66C69tCYATUX+gfF9r2lFkOa6L9ayruy1XjS0ROKV74q7iSe3g+qBO1AiQHwQmLK+PCbmDMzGCnEG88vNh7okLLgvbicUoAbVKXhqhAOyPhjfGgDPnPLHRqUQ00THpZv6cIqoc2MxAEQZTguzgPIml0Taugw9FS5PejOTxFQNd3QvHdd0PedGaf6M7KrhTR+dPeMs7bn7s+eWnzfBFNKyIGcIgyhP+dLUb6YEtE5nxNNyxIsF1PAJOIxplQyFhKcckbOVgBlQu+Rym5nXvdkSDS1fa3CSpH9YazYKEqlApfDVS4+gE9b2QaXyH65mG+EPgCntXucEA0GvHrhPMyDERJlC2IJLDUAd+EyCkmmu4WEEIfc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FunctionFS AIO completion may release the last active mm
reference from ffs_user_copy_worker().

Synchronous mmput() can enter exit_aio() and wait for
outstanding AIO completion work, potentially blocking
the ordered FunctionFS workqueue during gadget teardown.

Use mmput_async() to defer final mm teardown outside the
FunctionFS completion worker.

This patch depends on the preceding mmput_async() NOMMU
compatibility change.

Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")
Cc: stable@vger.kernel.org
Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
---
 drivers/usb/gadget/function/f_fs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index c4fba4d11570..81dd97a7c490 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -881,7 +881,7 @@ static void ffs_user_copy_worker(struct work_struct *work)
 			kthread_use_mm(io_data->mm);
 			ret = ffs_copy_to_iter(io_data->buf, ret, &io_data->data);
 			kthread_unuse_mm(io_data->mm);
-			mmput(io_data->mm);
+			mmput_async(io_data->mm);
 		} else {
 			ret = -EFAULT;
 		}
-- 
2.43.0


