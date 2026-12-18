Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 310D5606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OrxsNa17
Received: by kanga.kvack.org (Postfix)
	id 50A8F6B06E8; Fri, 18 Dec 2026 03:24:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BAAC6B06E9; Fri, 18 Dec 2026 03:24:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A8EC6B06EA; Fri, 18 Dec 2026 03:24:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1769B6B06E8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:24:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6BD9C8065F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:24:07 +0000 (UTC)
X-FDA: 85556416134.04.C4F1FE2
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by imf01.hostedemail.com (Postfix) with ESMTP id CEBB740009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:24:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=OrxsNa17;
	spf=pass (imf01.hostedemail.com: domain of jthomasp@qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=jthomasp@qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797582245;
	b=hRzBE6gvGSkod3Ad/eznULAKIopvhd+7RjFq4Qv5Jz9B8mPXp0Wib2qgaSrf3rxqzK53CZ
	5ynfVXOcIL82Cyaoip1izJpGJuTZBo0xALdSh3GbP2htr2x8lLgX8kHD+Cz2/7BTemVe+O
	mVJiLf+PzldajbCbxceWEovtKVJ7Zuw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797582245;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Au2FUT/aq0R3hQoVx+GRzeTv2VnzG2GFc35biUnKnKs=;
	b=0eMc+UXWDmgvi7WotOySh7sOSXvKyPAxk51jIU7HFdyDwvyHirmW4TVjYHKZxjETqwYM/E
	DMFCC4MKzrE4AWolgBYPz+arBATenxye3pmRciQqa0J0OCz/msXJey2RiZSNtRVLFqx3Y5
	mZNjHBmxQcEx4FuzhYPvGyggJ6oX2q0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=OrxsNa17;
	spf=pass (imf01.hostedemail.com: domain of jthomasp@qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=jthomasp@qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q9mZ2015425;
	Fri, 18 Dec 2026 08:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Au2FUT/aq0R
	3hQoVx+GRzeTv2VnzG2GFc35biUnKnKs=; b=OrxsNa17JccrVVR8on0y7uSnN/a
	O/88sAWar/LdcWBdlsxiiLnD8MgYCd02bs+IJtYiXCYChZ9cFUoHVeqIYeJw+a58
	iQKqSsGTtg1tPvUAUCR5NC7KHk3lKK18+0luh7f7HpSkldBJEC5y9NW1YYMqLLIO
	jXyz8midQcc4traDCMBfrL1HsNIjO/itpYMsbaQRoyrx5aSFWOyU0DEBsfAGHD+T
	3KyMuGUELpHXN/nvnIxVfoda4W6b52tLo4RcM4v54nWB0p+J6c8YZvPNWI03LTAr
	i1qccL889POeMTETMzcpQ8RuK8jVJq9HobL4Q4bsQ4hnv7eORyFZUoypy7g==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaq0p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:51 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8Nm4P2026570;
	Fri, 18 Dec 2026 08:23:48 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-jthomasp-hyd.qualcomm.com [10.147.253.101])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BI8Nlhl2026554
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:47 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4845913)
	id A19B021CA7; Fri, 18 Dec 2026 13:53:47 +0530 (+0530)
From: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
To: gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, liam@infradead.org, vbabka@kernel.org,
        peterz@infradead.org, prostitisgabriel@gmail.com,
        Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
Subject: [PATCH v2 1/2] mm: make mmput_async() available without MMU
Date: Fri, 18 Dec 2026 13:53:39 +0530
Message-ID: <20261218082340.3402819-2-jeff.pampackal@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
References: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ed97 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=mFpDiUaHuVjIO17bCSEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX60zvi5S0yeLb
 +bu1nQSnE+PNZff1+FEP4U5MaCJ8ZSfeUkWkGwm82w3hBO80oDZTfmOboNxYUupPKMRMZQIgSYr
 Yoy8GgePL/CXCU3O1+GejBd/Sg2QGE0=
X-Proofpoint-GUID: 2cgRqbjQ7JTYxMEIl7dSc-9KLpmhg0vm
X-Proofpoint-ORIG-GUID: 2cgRqbjQ7JTYxMEIl7dSc-9KLpmhg0vm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxomaMLa2TKPa
 FAle4nFHR/3qlr9BBD+41ywAcUDbptyDC6aaE6mGjUOgFnWDcG+P/ArefFpKXm18I78ofSbkqcF
 ztuuSY58TxlQhkQmCb2yHuR5mnEzEJozUc+kE4rb8xZgRzEQh8w7YbhDThmHJgkXv5lULXexcih
 EhySey6rU3AZgiAAoRLytCm/VY+J1mOEvn8t/2KUt8Ry3b5EXN2N9daXRwMngEonk436a6O8DKO
 FpliE3ZaHNJoUft9FxFuIRbCiQpg3Oj2i0aBH6UQm/CPiCfodBd0dejNANnGnL6cNLrcyipEdxj
 Rb3G02UBJ8SGMwf1gdg5Pj73wPxSFWHfAHVgYpJo622EHFl32cMxRzTznhZ8uyj96OlkD4hxsl4
 kQxwQOjzMM4GXhYYNUXhNDzYr0yy5n/AAmmosd/iwXdVjOJAjgTFnoDUuzzlzr7GMN2Z4qmH9On
 UcU8EftE7AnpaFtwQdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CEBB740009
X-Stat-Signature: ior1c996x51m7swckmnsk6qtf43y3n1s
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797582244-495188
X-HE-Meta: U2FsdGVkX18Xzq0cV4Mjq3qI5XfTK3GTY8gYDVKIzRUQxk0weAjwMaHuC6ZN3cQgdU0F8SldRyqf4KWP9h4fAjuy5uayM4aEnl4kLyBwf38E8uqjRp37Ehq1kl8QRcvHG5d3L0oygqbbFBokZG9/i7b6ayvUhcd81rX+w1bVsYwrdjfeka8cyL57p0hMKxZgHCHrjdDrzVQuuO8xTCz2SRVLYkLTkCsNWSZPZY9kw3Yg/dGvOWithP4ILE+RuJd0jLyypNIVmQpeTiJkg5xQTL0HQlXFLbPZAwFge69f7HmdEyDaCuKuuqRZN4l5LI0a8kp0XGNVn5jxW5zjFuYKq3lzSfGBy9QpABbxCOzmAmeJ3kIwIGl63ujdo6fVZRvZIA8rc0SfAI2ul2DV+dRw50GSFRk2WC9D/Yh6rxPT2XVY0BE0Zo6grOIHk7upfwL6aVQoiDRsSoHJmwYugKO3PnpDBuMOrjgUeqfu2Q0qqIBQX2pD+DTKN1RAhpqoDX6qtSWstgOHYrOaxYT2LTU0MgxVfQHHnnIGpCmLGYqhZx8Mk+acZdAgrIguWxzKqUKPNv3ei4DORvRpuhblSXZZS63sFv/aBQidB5Tp2AtbVy9uP7KQC6QWXkSuSrRjUdlYdFiKNg5EoRXHLtOSkNs5G5AQeLpAJcp+89Xc+fLBgHL8G9WHOl46d9UcKKkf4XVBY6OHR4zoOrTK9/D1d5eo9JEyHKMCthhp3rH6lT16GvGrRV9z7Z+ftuirYvTBDVRJkC8jaE2bWLaw3/yO6+e3Smi3/TdkG7X8HyRv+K55zI+91oqXSq39RHiqYKJGFGBZ4+Z6PLQhYjt53M3kwOtunkR0+oF0wy84Uv3Lqk8ZpT9OSHgk2+RpMFvVuxOAUfhSK9trI0f1KBhgaYXE/pXQVBkPkjtFk0cbgtvj8lU5ogqQSwJmYXPNroG9fhWVxj6EwQ+tisMaF1k0ThQU8M5
 +RdvrByh
 XXlPMziIZ8Pb0venvrVp3dmremJGMV9RPsMgMr1pONAYAwNXsrXbxqUbopN2UnjWtus+TihXwAp71MjwjAnGNGVllf8BvR5dci7EbwiXWXZK+MoMpjBv3mNKdth4JOyODE/Xp0ujSnfqzmmJz0kbI3FOvmEVwIXqB/05QatyE8HIY1wg5pI2EqFFjqDacZ3Jo8YfIKbHCb/PMS4ORVr1S5+N5aQuH5AZ0YuF8tLpuaTn1xqw7jTeUW6VD0tUN0axFmnn9+OxQ4ZleqbUT89YWf+PGtgoS3C9gRAOpkYEiP05sIo5zoV6MqiWkpj912stZmwUkcbxsgTTwU5EllNBcTa4eeRMUOomzVyAo+SEHNOMQY/SF7ADATKCaXRw3fjjEx0PUBK5htlzGNhFd79ZlDLZIGhED4Q0AgnfgqYcDVf2/QZNC70oR1Kf+KLY/uS8mU7tLkXz6weGZr7Bp0P99aP2boq3g3ExjEku2uFo6I+cGXD7cvBVEF1z3ev6lotecky/uWAhddFuPEbDnVwpIxM3qm3NOAjfCCctUD4H7KzuVm93MefhOjmaBowvg3Bc93eVbyAhC3WjwIv5UmJvDD21vir732hC4TcGaIv3Ue3oON8o5tEPa80Y6O7HxVbfSymS8HSC1xaoNGh1QPkPH+JDw/GGa6Z9zT7WePo+T8Xhvp/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mmput_async() is currently guarded by CONFIG_MMU or
CONFIG_FUTEX_PRIVATE_HASH. Since CONFIG_FUTEX_PRIVATE_HASH
depends on MMU, the function is unavailable on NOMMU
configurations.

The asynchronous mm teardown mechanism uses async_put_work
in struct mm_struct, which is available independently of
CONFIG_MMU.

FunctionFS can be enabled on NOMMU configurations and needs
mmput_async() to avoid synchronous memory teardown in its
AIO completion worker.

Remove the configuration guards around the declaration and
implementation so mmput_async() is available regardless of
MMU support.

Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
---
 include/linux/sched/mm.h | 2 --
 kernel/fork.c            | 2 --
 2 files changed, 4 deletions(-)

diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
index d7c6a942aa7e..52be9c9127dd 100644
--- a/include/linux/sched/mm.h
+++ b/include/linux/sched/mm.h
@@ -140,12 +140,10 @@ static inline bool mmget_not_zero(struct mm_struct *mm)
 
 /* mmput gets rid of the mappings and all user-space */
 extern void mmput(struct mm_struct *);
-#if defined(CONFIG_MMU) || defined(CONFIG_FUTEX_PRIVATE_HASH)
 /* same as above but performs the slow path from the async context. Can
  * be called from the atomic context as well
  */
 void mmput_async(struct mm_struct *);
-#endif
 
 /* Grab a reference to a task's mm, if it is not already going away */
 extern struct mm_struct *get_task_mm(struct task_struct *task);
diff --git a/kernel/fork.c b/kernel/fork.c
index 19c2cf8dd9ee..aa6a8115cd02 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1200,7 +1200,6 @@ void mmput(struct mm_struct *mm)
 }
 EXPORT_SYMBOL_GPL(mmput);
 
-#if defined(CONFIG_MMU) || defined(CONFIG_FUTEX_PRIVATE_HASH)
 static void mmput_async_fn(struct work_struct *work)
 {
 	struct mm_struct *mm = container_of(work, struct mm_struct,
@@ -1217,7 +1216,6 @@ void mmput_async(struct mm_struct *mm)
 	}
 }
 EXPORT_SYMBOL_GPL(mmput_async);
-#endif
 
 /**
  * set_mm_exe_file - change a reference to the mm's executable file
-- 
2.43.0


