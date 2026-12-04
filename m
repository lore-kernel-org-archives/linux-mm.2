Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEAFB606A33F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xm9Gy211
Received: by kanga.kvack.org (Postfix)
	id 052316B05B6; Fri,  4 Dec 2026 02:42:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0027F6B05C1; Fri,  4 Dec 2026 02:42:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5FD76B05C2; Fri,  4 Dec 2026 02:42:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C745D6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:42:10 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5CEC4140258
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:42:10 +0000 (UTC)
X-FDA: 85505507220.11.272E151
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5B664140002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:42:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Xm9Gy211;
	spf=pass (imf09.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796370128;
	b=fib1/MPLMfMqw31AI2IZ/cOLZozvRKt10TNftCdTnpBK0idSb1c+u7i6eKqQJuejYH9LmP
	vyNp4Sq6e7kKkOLgTUROm3F8J8VGWqjLNUIpEVZhJn+bBVcbT83maAmqFid0ktv/yfQX3G
	lPjmAf5uU70JGitFgvZLNSfCIp7WtVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796370128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:dkim-signature;
	bh=Vrg9/QwS7CJwPYKrHVKYtqYe6wm1glqP/mylrHYtgfE=;
	b=n0qBf7v/1I7OKG8P/luvoj3K27E6K3hDQ1Peh5xFnLp19YD+VFnbhcM4Dk9/OX2tHTR5JA
	czkiFXGERag7WeQg3H2FaJTpSDg9YWCU3LbyjDcMyDLpduKSDi0cJLroKSvOKbq43nLXxP
	d8KS6T1DZlfQXSWBFJlp6M9dKVpEKgE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Xm9Gy211;
	spf=pass (imf09.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0IyJxmWrGXsJYBtn51vQievnvlfZbVrQOCmpGBJp5h4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796370126; v=1; x=1796974926;
 b=Xm9Gy211ImoNceKGz8fZga5pEAlJqwjagawNHlfVF4BL7vRPcP17nzj5JM/JEN5GtO56LyrP
 nGlqqUDeXCJwmSiHfjI6RH27aNqRZ/XlYB98tNMoNx7t0Ai5f6X0CBbWuonkAV/o9dbmi5ZADfz
 W5tnB5bu9ZyyklqYzULv3ILg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b98425db5bd32279;
	Fri, 04 Dec 2026 07:42:06 +0000
X-Mizu-Trace-ID: b98425db5bd32279
X-Migadu-Flow: FLOW_OUT
Date: Fri, 04 Dec 2026 07:42:07 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: hppiscas@163.com
CC: bsegall@google.com, colyli@fygo.io, david@kernel.org,
 dietmar.eggemann@arm.com, juri.lelli@redhat.com, kees@kernel.org,
 kent.overstreet@linux.dev, kprateek.nayak@amd.com, liam@infradead.org,
 linux-bcache@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, mgorman@suse.de, mhocko@suse.com, mingo@redhat.com,
 peterz@infradead.org, rostedt@goodmis.org, rppt@kernel.org,
 vbabka@kernel.org, vincent.guittot@linaro.org, vschneid@redhat.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_fork=3A_use_IS=5FENABLED=28CONFIG?=
 =?US-ASCII?Q?=5FBCACHE=29_when_initializing_sequential=5Fio?=
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
Message-ID: <1E3AAF9F-466E-46FA-9155-C885BBB81775@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5B664140002
X-Rspam-User:
X-Stat-Signature: eaasohqeodieie3zruahq3wsakathzfg
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796370128-445929
X-HE-Meta: U2FsdGVkX18uhtVE7NSs51iD1jNIL7snrMCrF8dARyGgnZo4NYjlzq1ak6zzI90DLxE1Xbimg8rNn6vkAuq8aGHtlVYORIo9LUvqQz0y/1doRCCwb5j6z03EEFUkV1pG8bhpRpqdtOhY+/j9SLoEnDuwoLmARoUBOQFM/NxmBv3y/p5o27N+un/4+jR6YLmeZxR5Keo1jUd17jV4LQKCqNXc1lFak/jYiQMtSkRVWs29xD9vHbxEp8MA/WwIRlay2D479FnXQZzVLqBCNwHwjOvGoE/uTkLSCasi5NjlZNAmlBRJUEoi2Q4u9uCIipADG/pu1hrCU2zy5NoOPPwjcIOsbeVi5DIB4kzBhCTGJihP1SzzYrOmEO5XIDSKFgLFUqENxI6UDtRVH/bdhf5e0Mo4GxEUOYmZc3rwOh7F39WgSs65S67euamhCwcZkvqKgohthyLSONtZbUzWr/vshnt7xtz+22SzVg7HI9pdrWwHCnw42aMdqVgoer3AOuwY/dbFHQW0sKZ/Hy7wIaQm10briSXmQyBmDmmLCSUVy4+EmqOCbo3Ss6TVMj5AiZF8XEsXq3Yi5xT713vWTK2rPdeHAiNnTbtP5/40dfyucJpStkch+DChx9C4v0K9klTC3BuBCd5cCc9Fj20aQWW3chQv2J6bGU4bsdCiuPXk30SnFT8AShTn1xuzPn8sJSREsSVXLwStCfMBLVRKfiAYw7br2r6fOAwREPRoyWtoZ+8tS2l9L3aqZT+FbjdmCACuSJK/RcLNOgUqL0nSVJ3nyLLRJfthP/0As7f0Q/y4XALbrrdetUlvQj2FIrJQnFBwTO8UFBkVw/ovdw2MQ6fLlVdJp2DBNkKqpIXt3hCVwlSGfId7UJqtErtCCICixwXupmjatn2RoMGavZDp4Oa4YE7yL/FdEfhbSPHocS5arAN/0t5zKexwneCmIZz9EtIEsi33MSS5ovX+VIZi+YJ
 D2rfFfP0
 W8jx0unigDqRa9paByvTU8OKvbzPiXRGeXLLlWyUAdM0NjsVvgT/FfA4nQ+Lxb475JIAe7hQv25kz7aIcQtIaKLaFH0gk4mxCon2a/eg/uzIAnaT1sk2S/snsSsEObov2iElqDtKN+Wa/xtkUzGXT7Dw2bcFP1HtLPCB3opIAom3f7f3ZkfT2SnR05qqZZrr+l1g4X3DBKd8dexYF89Oj02plOdiwZb4UTtdFq++X96e965FwZNzmQWc62jxCx2NjGYd+nNe7b18Z8UVzLZg2ab8W4JU3lTqCW1yHbzEl5Y87MX/hiUQD2gt/hLLseluUAfVwsCP/GvaULGHViyz/QHL54EUgwALMaGo4GR0zICWwy7RNsZ4RjeY2zjN/7q3Kc19gSFGO8F1KYwyBqJQvkwcqo1J1j9pVSzIu3gA3Yms3fHuVFfjF8DxLlTTE2vd/gJMU4U94QNiVVOIpylSuZ9kJe15/XWkvEWFRz3Kav93bOJZOF9Gae4KCs5Ozt2U8+WSSOpHjTBuA8Q6QtYAUYaBxbjVoVANYln6lbkqtuKHG9zRvoQTTu8XA2lV9JlB1YdpCD4u0ZZ86dzuqbeF6JcYZOECcvXw+hMS4/VxaYcDC4ho=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4 December 2026 02:28:03 GMT, Pengpeng Hou <hppiscas@163.com> wrote:
>When bcache is modular, fork copies the parent's sequential I/O counters
>but skips the code that resets them for the child. On a miss in the
>recent-I/O table, bcache folds the inherited count into the average
>before updating the current count. The average is used to decide whether
>to bypass the cache.
>
>Reset both counters for modular bcache as well as for built-in bcache.
>Leave the bypass algorithm unchanged.
>
>The issue was found by our static-analysis tool and manually reviewed.
>
>Fixes: cafe56359144 ("bcache: A block layer cache")

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>Signed-off-by: Pengpeng Hou <hppiscas@163.com>
>---
>The original patch was prepared with Gemini. Codex assisted with this
>review and revision (Assisted-by: gpt 5).
>Built fork.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BCACHE=m). No
>runtime or hardware test was performed.
>
> kernel/fork.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
>diff --git a/kernel/fork.c b/kernel/fork.c
>index d55a7d21a8fb23b908466b0024aab3f917a6eb7b..cefb6e97b83a4bd9b2f5c94c46e31b5b57d5cebc 100644
>--- a/kernel/fork.c
>+++ b/kernel/fork.c
>@@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
> 	p->blocked_on = NULL; /* not blocked yet */
> 	p->blocked_donor = NULL; /* nobody is boosting p yet */
> 
>-#ifdef CONFIG_BCACHE
>+#if IS_ENABLED(CONFIG_BCACHE)
> 	p->sequential_io	= 0;
> 	p->sequential_io_avg	= 0;
> #endif
>
>base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
>
>
>

--- Thanks!

