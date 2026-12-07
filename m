Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF065606A685
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilozC4YQ
Received: by kanga.kvack.org (Postfix)
	id 596C56B05D2; Mon,  7 Dec 2026 16:46:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 547A56B05D3; Mon,  7 Dec 2026 16:46:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 436706B05D4; Mon,  7 Dec 2026 16:46:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1BAD56B05D2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:46:58 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8A7A680B00
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:46:57 +0000 (UTC)
X-FDA: 85518522474.25.B9EDCF6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 65756C000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:46:55 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ilozC4YQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680015;
	b=joVhHTjQsB+DFkFpDxyfz/E0Dfy9BxalhbKzaFZ6feL3j6We3d1H4VPdX1FA3rJMEfuDL+
	mEOSDL7TieZi+Km1xvVz3L0eTzPy2Q4b2hIrcsXlJewZRWYL7GCLTRLel86nKOPycKGfXM
	knpY8PjniR6eCKCJSYWm1giw6AleOUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680015;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lSSsdPpnyk4hz62Y4OjBnOrkOuDr6/FMZiwZ/33DDoE=;
	b=XAmDw3D79ONn2Jr0AcLbgsTFahJvRzL2ifodaxlCvBmcH8e1lISx/ZDdKdxEzVZieUc3A9
	f5HkpM/lHugFg2KY7ui250ccwjwBb95gKAM4QH4ATJbzvNh/Nlt/mUm+noePxQkv+efES5
	OotJLbfIjOOsDm8o5UFONj34kSLnKe0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ilozC4YQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BBA6C447A9;
	Mon,  7 Dec 2026 21:46:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29A711F0093B;
	Mon,  7 Dec 2026 21:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680014;
	bh=lSSsdPpnyk4hz62Y4OjBnOrkOuDr6/FMZiwZ/33DDoE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ilozC4YQDgTPRgVlxQ4jtTAlhzoTUbsXXCx8iyX3TLrqjBAWRsILMSK+whbvtBg3a
	 zYdXdvdj3/Kn7bWa+CJeWl50tQUu1YsqalIwzeozlu1mH5LkgHXEX99Ia4c/WdCXv2
	 Lgv8vxDPpIodCZOZ7KxZZDjHTBrd3Gh72nifRQniWRl318R/Ebyx/sI3/oO7ipnM/0
	 NPem2atm68y8ca72Upryq7N1wbVPZ/xrFQH9O5SThOfDJgLaYvDVFy/zSVyiQ4WtTW
	 EU4iUEkNC0Ndip7GBJa1SdKsCvt6X2FH/JIlAjmE/wWGtfYugQlOZP2270WCinXLZ8
	 3Km41Ms8GYzEw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A6D9F780043;
	Mon,  7 Dec 2026 16:46:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:46:53 -0500
X-ME-Sender: <xms:TSkXa9V3NnY45fwTf9gVWQoRQthbquN3AiXdYL5gS5ZtVkXQQsbjBA>
    <xme:TSkXa4Y3xU4fIDWK9mblru8nZs1N4s1i2KXH3ohl9GBbNEDUB6UIT3hI-j6zF46XT
    kd6eSnlnR_3zFBuar_L9S4jH-eceFKINocw_a0WHpNUD8_xU1adhCQ>
X-ME-Proxy-Cause: dmFkZTEvBEZOdat21h5eTrBk7CmL4zVA2H1pTlYP4k8PaFn8wM8Ze7NzC0nlqTsSMUTHD+
    vI/974Ci2PROPZ9zmtASbMrKJt9Eob1IMGlgp6NzsBIE8V0+PDx5KLJNeG8izj+DsUoTTs
    0ORbkgyCoMW0ulaMPodOtse6vYZjA2TX8pJaTNwI9r5PQ2DSd2ohPzFVAOebXGdDTQ58h4
    3nteiA6jfcoWzK58lXGAFm6KxbSJKwMZzsnjmsLwhYQu+gTf17BsxG8u3N2QYdr6Tzvlyn
    7UwRVq3H2yvNOVZXcmyVHC1yIV1LooeBm8qgAV3ZGrnpd6fVUR54UdUybBJotXOEpWscIY
    +MoixWrlGSm3CnlUgiqvgOp3JIZamny8/U7WiNUswFaFq+We4E7v8s3n2iIExIf+AJcU3E
    4ZWzhH/WB/BZV5CaDSLe087OoiGUlJaZBA+p/FotT1ri4sleRPLrxhbksnv+C37qyRRTv/
    EmEkO/y2EDhfY+crZyWePCSoFMgDphcoxtWa/e9dxBRGOR9wpFFRojQg35l7cCEOtaeJiU
    vofOoRWb90ruzzwahDKU7bEIg/q129sex2GPbEu+7auYcSudBdONRRUWBILlh7TCSOQ/7g
    4dQ9QvNFTmaP61/qUhpWSywy/E+ElwLY/4BCBN52G8eEITZ2Ge7qMfD50JxA
X-ME-Proxy: <xmx:TSkXaziIv0ZVpqz9UeYE9EHenMOr2WyA6sbN8kktvwe0XlHFHBKVqQ>
    <xmx:TSkXawxZApk7QfPxj_AzyKb2QnSd71InUJqam4ejjyVuEVORwtqaIw>
    <xmx:TSkXa7_h1e4COQM3TITZ48yEAOEHZhMddocnmaxX4UoVY8At5Id6Ow>
    <xmx:TSkXa4JOld0kJMLO2vx1ZSL4YrZF0Ezm6XYs32Chm7gR3lJ9a-wjcQ>
    <xmx:TSkXa_57xXNPUdJ1qOynVh4lxPFZeNOLrDxlRHgXIE3w_81bg7GSBNbC>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 76597F60088; Mon,  7 Dec 2026 16:46:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:33 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-4-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 3/7] tsacct: don't read the leader of a reaped thread
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nkqt3fswsgr74e713nuhjx7jbi189i4p
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 65756C000D
X-HE-Tag: 1796680015-938280
X-HE-Meta: U2FsdGVkX19tN/D5XeqpPclglzlJLYi/HI2CdOBUYHqt8rsUHjXHpXT0vV9dwxtjw+ouoR1rGXZMB8rhsQQkcr+V0mHW36Xsm90jpq4p42nM3SUAK60iFac+j7qhZOth1afULKsLkCUxYwTZ5KSfFDM+ZG6Psxsq3vBCDAzla7TlkIXlT27EcwhnxFsyympcAVUjeFwj+xHxupSrzrFrmO3uyZB3MZ1iqMxEyll9DU9+60CebAf1jP/ciph4ZrPyUmradyDBOgjkrLwMJCiStnBerfLLYF7YbSSW/ab29j34luD1tvnG7t1bDzbDxqK7oOnREYjAc+1FtX67q21guZh5nbcyCs2hdGW8cOEZKvnaB4e1WBiCIZSWPkvEAiQYsZClYy/6RD8sI+1GjGuhWpaODVEFG41JyJ1U3C3SyBElCVCInm2bkpaFjl5197HAQ6Rbfn4CBeN2bKEu6oy7nS5T60TdMnuzID6ywlIWITJNUrSpsIxHY64fwWA3GD//Jo7clJFUugaRX6PAyeqBmFdVO1y/kLd5jdKsfj7CdwCPJeWB97tvz8f3GingDdBoSFIugcxv252xvMKbZjqZEGWT35K0C3XJ9E6s5Ye8V1l+X8OWBbMicWVE9hXGqz/iJ8VAIygpZSuEVI+xl/MOcBQ2UhFfJ3UbaP/YfTDad9tGI8VLvdusXiqUQghRJaLRITYIM4mvKAH1x4m5yORcuKN0LHrXk0LnTjD2yFXh6zyBKyYkIbjpEoJea122lYr6J6fQXSKwx9qN9qL4mYBQMKy0EMQJ0O3+2Egj9p6rjAwzDPzviAWwR7YQd1LDStbn/gAV41Hc73txEIlW0Cj9ZoYMYljM+XiiRk+GIYYcs4bTT4X3AvEjTRRwIsWd8qe/sl3Qiu1wUSMZdBo1pSaUiZLeWCnw3OTVLdJrkA1wd42rsU8peX9aze9WzD5lYFPKYZevqjQxxdzlAmJ2m8Y
 mndYIN2L
 IYhNDtRvImwEj0PJJTLZMg8H50DgZMr41AJRbWhZLJBVNWInmIjFWSPl/W2DyVbM20S0rg+oVTqF/xxqxpny9XqToWj7giiscc4JYiXQNNxuxZnH2xjgZK3RVYpXNopyPm6/usHOpirbftv2nuFti2FgmQj37+WU/a0iNAkJOzFzmGy1my8puMFqJdBBB6wqY+Mth8dShlDICkd2dq0PrKr3K29bsdfmPeNQRVWWjn1mudcuBT1dsLisVVtr5MGc1CDS3OWPbhobdUrRWcozOqrbKbCEgWAWa8nwThflM8FFdJBTQWPByHm8sES1xtdA/gkhwGrHvdS0R2ooNjmFPFB6e9hsJyQiQHKFXFN2phDlUzYNGdbTW/Sq07DXNE4E0hHr8ftT0DJoIuxlbySxfmnW3iGE1ck68Q8e/cBvmfkpR2/hXHnYRfnM04nzBLu+aObu0qU+RoY257HqHJGgm1UW0ejg2LpzDPowGSPal0EuelQU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

taskstats causes a use-after-free if a process exits while the stats of
one of its threads are being read.

bacct_add_tsk() reads the start time of the thread's group leader. But
taskstats only holds a reference on the thread itself, so the leader can
be reaped and freed in the meantime.

The fix used here is to read the leader under RCU, and only if the
thread hasn't been reaped.

Fixes: 0e0af57e0e91 ("taskstats: version 12 with thread group and exe info")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/tsacct.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c01..d8e941674fb13 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;


