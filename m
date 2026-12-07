Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29142606A695
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Oz6+zL
Received: by kanga.kvack.org (Postfix)
	id 08E5D6B05D5; Mon,  7 Dec 2026 16:47:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03F696B05D7; Mon,  7 Dec 2026 16:47:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBDAE6B05D8; Mon,  7 Dec 2026 16:47:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 66E896B05D5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:12 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DB9D2120AFC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:06 +0000 (UTC)
X-FDA: 85518522852.09.28A66C6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id E1191180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:04 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i3Oz6+zL;
	spf=pass (imf24.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680025;
	b=8EOdtRVrDBRDj3HmDhAmjZETAnPgkBG+W5J8lb+YfMy1V0kFbeGbZHifQIJydM/3xyT8fz
	Z5uRfh+ZypGZwR6qctuwfeLRVXTKpyzpzPkEhVrrA9ERINV8USW+P7rQQw7ymZeIgYrdse
	Owk4AAY78WDm/WYRkFOCkI2fh2ZLe6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6r1aYfobYrI9M300r7z1lnMBWwGEeHcDV59a9teu5mE=;
	b=3H7Boc0eVMKgwBkaxGifuMs1WD82ftzoWi9R3K3a2o7rAcaR4meuKSgJnWo0ilyjr1zZdd
	M2Bw8fcwY0qWOQs3lhlB8rMzAO90kDNhwpGy7GdDc1Xu4/NGuxop8vdGOrg4MzShUSA2iv
	HilBV+rXg8TWTeokDojanCQi4YnJXL4=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i3Oz6+zL;
	spf=pass (imf24.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7642F62350;
	Mon,  7 Dec 2026 21:47:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA5C1F00A14;
	Mon,  7 Dec 2026 21:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680024;
	bh=6r1aYfobYrI9M300r7z1lnMBWwGEeHcDV59a9teu5mE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=i3Oz6+zLoQ+lVOZfnO+1DF7n1JtltLHrzTzHatC0e/jOga8u0OYR+BUqkTRk3XDam
	 c9k/NxMu+7/f1fRlcOBRSTbR/nbmRtxbvCenob4V3OfW6gOdTfQvb7ucS5F4lAzdrz
	 ortFE+kf9r/0Fi8ttnXZEXPPm0KNHjV8LTl2MLBnAtIovs4ekDZ1c/iLkxMQbFBoh1
	 T72HgFRe9KQGFWsoNxhQni8yKz4ewUBjBSexTDjqZyNKJHutOhD96+dw8p9Nj4uuRd
	 Xru84D0XXSN4d9MPtuHV1T2SvV2ZRO8bU94S8C5MeXLS6TL7iUmtV2owCWnr7qRGJd
	 AbivLrpRaqtlA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 30B8F780043;
	Mon,  7 Dec 2026 16:47:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:03 -0500
X-ME-Sender: <xms:VykXaz1kIDZypWUkQORhDDUlTK55KMa6COCPtGDxkPrdbdHd8gGITA>
    <xme:VykXa85PpE86XZLNJ3kpATDQn2X8PZJzhhqZEJuKbuyYPXw9iGubzURmVFTpc2Raa
    dmknbD5Qvcbgz62jLeD9KhlkM0cF87-aS1L1XRcLyg6ehKxh55ljiQ>
X-ME-Proxy-Cause: dmFkZTGdOTSfdBCoAsPwnvw2ibwA2cv3G+A4a49iRe5Ipkq8f86if4BTdSwPxPnzFbnARr
    4a0YJw2BoXO19evb4O3peA1Ht1iOcT/s5++VqEUKIy3x+lKe8pte6s7ru09Bvr4iVhsbhR
    MHz5ZcgGX3SDfvp6Rnki7ElYtZA+iSCUIB67cTdmdc5gYKkciokLirrHMbqDbTpejqq6yg
    p8DTYewSbmnU+yWxRPh4ORq+czJa6t8GAlIZjJoXvSm5liaIEfgdqzgs4NtshmAKPW1RHF
    9WkDLY8V4EviIww3BynvFv9hPI2XHJEtdKMJF7G27+vue/IQo/BOpXQ8/PZ1D01HZdfXRu
    8RLslE91ohPYs31M8+2/njQD6WXFWx6tzmHdRnqEjdJlG0EX8/A8asbaf4YDyCXRu8/MUM
    VwIktfmwYtCK0mx4aTJflchbves+8qP4UeHn1/WtvBdH07n5ufdq9y4Xwb/HhmbkSwvWvg
    TlB/t5TmdAMilaYavaBnT15pryCFnt3hC8+E1jppznhpNl++6w9OgO8joFJUqDYTs0ykX9
    SDqXW9grYkOdp4tr/u1KQ/GhJHEMHyuwXgus8i0bLbyAA6EOpaDG++LZmya/wxySeIynff
    5KhzbCnL1hRo6qayBavdROmrC5fXB6/9e/RCchBv71CkEqVithS4l8uj2LQg
X-ME-Proxy: <xmx:VykXa6Bs1Va5QtQNpZo8tw1OWLr_-zDt05hLpAndd0Xg1FlMvnfZjA>
    <xmx:VykXa1QJat3_D-olEErY0DjsXSXY63MHqnJrBbqytc7C0VKOJ61FyA>
    <xmx:VykXa2egvCkepxzttpbLihJUe7u1kEM2rcau0kIJEt2nB89XGhC9PA>
    <xmx:VykXawps_7P8xAC9NmG9w_nYlLi5jzcEMW2S4BT1eCAAqQI24Hsnew>
    <xmx:VykXa-Y-3D5tunQZ0Rb4443BGPOYyZkDv-XblwOZTNOU7orHYw_X_ZUa>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id F188CF60088; Mon,  7 Dec 2026 16:47:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:42 -0500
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
Message-Id: <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bowy5xcftyb4bpu3rkznfuf4kh46foeg
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E1191180005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796680024-345262
X-HE-Meta: U2FsdGVkX19vw1v0n51R3BdmMtQlDIVKXaLMS/4Sfc36sKkcPJ+cy1kCwsB6/SdPK6bi+stvamhknWT4Di60TcUFpzwltGPvwZwOKCFk6ynzN5t1LkqcUkDwoIvvL43bAGY06+SMTTMiYPeVHNWjWdHzDFYHM7wBFqNAE13p2foxY8HLTDZGhwcPRHWCOn4ehTqmFsRVEl5uZXHA99gYmpY6ttQDwmeIZJnC0QA9ibdHJzHPPsEi9THghRN+dcUagKM4Sk/i8vurlLBdNV4t1Lm7/Iv7HItiPizJAW0SzmMGp/JFhba/FwduQuiGsSaPhw4TTl49ZpnqjyFLkK4rkYqUg4kLnps+Fz9ah9gB5VuTOHN8VBYZ4E/LylxTthsiVwac+YrJEUdDlZ1BzKC677eggE7OK1aDtSqlyr+dXOno1jOViPfBVoBllzGlib7NUznkKLvF0Q4us9YAZeCdIOfajEoxRc7YIUdP/wFW5LCY7AzIKFdHqPNuCeNQnBL1O1/3y64DWDuBUzz9kZING0a16sO+fhNnffoFJDEt8wfTeP/6cULQi22P343xztzAw+FaiA9DrWOoAPMyUw7WZAjmYO+bHRmI1wcGCwnIpbUQ/S8DW4d0Y1PYOdM3eQ6i+ex5ASlAflC285b/zQ8Bz2LwsAHwqAtT4AztbgRrRiGMYDjnpd4qKDeeb7MapF1pg3T0y9R4f+U6sgFQrwjG9ExnxHaHZTIOKSepufJukZK7IKded3EYGgTLjdwuHU89jMhvunUzR3KG48GgFYpKABs1UOlBEnQZoHbXaegMdZ3pUgSzkOiXvUO5/YnEpud1hUMNyPdrQ/8P1wIyDtz5OR7ZXS9C0S57SjpDVll+c1tPLmQmONM3zFIJXN2puKr8gr71FD/SrRgDV1ke5PQdDcbIkESIprHuEiQynE+N3zldMMSHZEqAzUsQCbqiOiYCOb5mWMlpj1/GmsOGlwv
 0pPflI2T
 PrdcQ5/w56zmrGW+DQI1DZUW1boe2uBA+GNtW2bibAUaihaz7ij9hIgOpvdSjL6Vr9MU5Inu9te9kFp89Kl7Rr8p+H6rFmi0fyLtFFMAtYF60rrVtonMBv2uCJadKeJlQzpm6BcmqzL2oRg+nWpqXb6VWoFlbGB7mfpCFbGsdfsUJZAsJ70XA59Y4n8udvnvN1ZDODDQi0vZTP96CxFSfW4XoL+jqV4MQglqU6+jKQSuUUznq/xvD7FU+TRyZcqF8WzRNaze7yqVXtebc22I0nQFRcU/WHadOtE8lv1zqurd0/hkf5RtjRy+rvd9A+ij4e8jkbirz6DEbogqbS8PVGdGx14pOCf9ya4VcTKWpAdZ2CPleqpgZMEQveRm7k8Qny6GRJCfL+pjWQJuLzmlo4dGt9m92vjBES4el6v8yRESBeuCbR4Gh+WcSmwK/7wQi4VOjhK9IFRazgsumz68lhJjhCsvI6hOsy7u+JW3pioUD96g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kdb's ps and bt commands cause a use-after-free if a CPU is still
running a task that has been reaped.

A task that nobody waits for reaps itself in exit_notify(), and runs on
for a while. If its parent exits during that time, the task doesn't get
a new one. kdb_ps1() then reads the PID of a freed parent.

The fix used here is to skip the parent of a task that has been reaped.

Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/debug/kdb/kdb_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d8..13b7fe6372130 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -2197,7 +2197,7 @@ void kdb_ps1(const struct task_struct *p)
 
 	cpu = kdb_process_cpu(p);
 	kdb_printf("0x%px %8d %8d  %d %4d   %c  0x%px %c%s\n",
-		   (void *)p, p->pid, p->parent->pid,
+		   (void *)p, p->pid, pid_alive(p) ? p->parent->pid : 0,
 		   kdb_task_has_cpu(p), kdb_process_cpu(p),
 		   kdb_task_state_char(p),
 		   (void *)(&p->thread),


