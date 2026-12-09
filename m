Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9024A60A6F66
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S61t4gFV
Received: by kanga.kvack.org (Postfix)
	id 439776B05C7; Wed,  9 Dec 2026 09:53:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C2866B05C8; Wed,  9 Dec 2026 09:53:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 263976B05C9; Wed,  9 Dec 2026 09:53:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C58C46B05C7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 225FDC0446
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:34 +0000 (UTC)
X-FDA: 85524738348.09.DFB8D9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6FD9720006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:32 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S61t4gFV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828012;
	b=qn7oD1z+sWuxcFbURaMAO0Fmnb7dwN5AIa+wT/mYvu39KovCruMKhQGLlTGp/MYDr3TbSV
	z8Hq+IeSk2oRopDe5qLlLBA8MNzxmP5jwH/nIPbBqln0lG6GOzUL6EhuxYqlc4L3TzwP5k
	R0jQAs/O3psA+QD8Za+fdZeoZXqJbnA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828012;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	b=8SXyJC1LZ8XjrBWwhfvAKpPb+9cg9jpd0PTSL3ZXntxArzt1fAzhLWKlEgsgkEt6EkHt7o
	N/RqbL0QGPjeRtcqeKtN6Zss7UVWc9JwYhjjhnxmpvwztag+AJda+EfmzT9injJx5GLGBZ
	Dw+RK5vatf6HC6pf3fQAeHtofTlxR/0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S61t4gFV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C602A45674;
	Wed,  9 Dec 2026 14:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4FE21F00A18;
	Wed,  9 Dec 2026 14:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828011;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=S61t4gFVsRmgfwtj9D3oadtt4Q2NVb4vaY50COz+KsFlw0RoxjI0CCFXQRRKV78ic
	 /yDB4v55WBaHTsQlPYpfrmOmt5hKMhze+0xF3cvxCWb2QPDxanDdvT3fadNKVCsVHB
	 XlOO/l8GKma0Y/62L5zkyD9Lxg0ipmc2RL8ZcJmIBbJL+fH6ozg3S9g/HAy+6iYffV
	 mQrFIJu0Squzrt424sb1wwcNZpQqbnQ+UPa9oybtSFvOqdlc0/2pqPJm6MTNQrDB63
	 vMKAOWuzx+bp3PE14IVYfGJioyPoslM6z/9U9JFq5AuQcfytJ9h357Zm/NM1WGYNO7
	 IT7KCH9+Ck4/w==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:54 +0100
Subject: [PATCH RFC v3 11/26] bpf: mark bprm_revalidate_files as sleepable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-11-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rPPS1sDO2Bgw335yezNfrliLxDbc2OtIPZHSnEHhBrg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWskgwiqJP0zn+nFfZfZTLpdf+QAN1iDHcqsZ
 /GouPf+clCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrJAAKCRCOsFbVPuyx
 LaSlEADiYlm7cEBTYDdc3Y7cmBj8kr9oVC70xtPSmScw1PU3YytXXywtBtBXV2GL036eKnrzwJR
 6ZkxTPGODZkkKToTFbUnzcXB4YP7O/zcVjjQ0muS2ucDT+TEjrjcTYV9idvtMG0il7tSfldS7Sz
 jbtrgqgk4FWNmsIK/baxQkJRrBT/Zmbm6+1x09G+ULI7AvVOq5RnV/FTVthcSnF8CmSE8xlHTFE
 +1kXbaPMPIRcIJ0CqWemF4NmzX0qZHO2PYcPc3PArG2K+PlxO74qQWNqz8l3sdLee5sYdfeIAgp
 Om2sxIoUrteU64EoSktI0pUimIOnt4UeUKBfolkb3rs4urGgm6usEkAqO8J504L2FY0HrzHHe+W
 cHkaEUJp7ofls8/OpydgB45ja2E2pqMjEuYdALIk71G3fmBFcwx8BruyZHowvAAVQbQvHI5F10u
 n8rfHgTp+JuWqhxtxnOgCRYInI+g4/8HKXFM+PMgRxGHD1wZFP3XRqO2S6zhLD58WCCaTBTtnIo
 vU9jVteZXV8uotgBBL/G8yq50e2grFBkiIhfHnpEC8SOa8DrmOCxrxoautzB2Xiy4RUVz5MhNCt
 0D7Xtj9axZYVSAsvgEzZLD9OYWy61HkBMLUzvyZrvXI8sZH/TcWNO6GFNw5+CAXFVH81j4t9ZjH
 tV2gNk+qxfFmgDQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: a7sxjh1skdzbe9g6cbyngyunafdutkwg
X-Rspamd-Queue-Id: 6FD9720006
X-HE-Tag: 1796828012-957285
X-HE-Meta: U2FsdGVkX1/NzePx1yAOJYFeRpfWy0cSs+keCLMMX3cjyonE9FVt9PLmbWaZwm0IcSMQpaWSSWdoMTGS8abQQrP3DN3XEQs9Cv0DmEq9L9kgs4h1G6Z6AHHIF1I2ZtSaR0C3V+zb/hBFIPaNUw/5Oge75WZY+B9Yc9SkezU48mGLfcjR1sf2r7v1IezTYyCLqrXTZU03WWWTzz3j18479Puv9gBzKf6PhZHkX0btyvPyi1jpLsgc7SWuN006o7CL5KncZ2ZOrHp4KiyVdikuyE4khdVk34VfJq+iIOQRjuf63v+KvTKGW2GWVXRyV0MQ5ZA8OOopBIwgaKrh7hkaWM/VVVaOkDwsgUDbYW4RGmxmmODWnkn+EqPR7IWpNAL/IklmaILfF7S1sZ7wtGGdfgwV6jrLSgXIKGs/Pbibre5/vUFoSjxCXA6PlvTkK/MOtoJTDjGFQji6myCNslnDDvE7mgEgNBhaRlH0id9LZHSKSI9azSe1+JGMAh9USq6JT1ta7KAWn9353sMxlzhQss+UlGT6d1F8kETpLf6Em2WHTNATeiN3jcFwTwz51SFQr7rtUSSbdaPUT9eJuSsch/UPN8YawQUwUg5iVvO84eslWTmuzl78z2LORCCwGUQp3hRVoGlSKUTFnZjFX7Oaay1D5NaiOR7lkTZOsC0Nc5XpDS9TKF1H2w21pLW4xQmgYEVCcstJy24Vk0iPKnXH8FvOVWFMO0Pg+4/Lr/Do5PDy/xFAQxYRmbzdNIh1N/BcTmCnHYa5ynEMT7p+oFXLFsTZw4294k3Wvi1mdrIk6szD7rpuOG/Idf/Ahlja3Gd+efraIDvOUm5zKjRc/ZAAy5QAKjF+iw2OmaF3e0NGKH3K9ECs1P2GYe+M8CkMPlanYSPZVRfsff4HpUYZ0cA4a3KTTKO4Ri6tv5LhgfZkoCUrp0hXJitPthXoOYeAxzYYP5MgOXe9Y366eQOy5Nn
 w3k/ip03
 8P6eUmJX8sT8xOGxcPHVBc0+ltwLkHNkh2lEOOOXCagfdE3OxISqPYwxsdGYRkDkfLPb3P71ENNiFv+5gid9KOdQuFTzxw77O1A/9EWO8MuQ0DomwPhHOZy7nV5kBaEfKQe6P6lTlVTl8tvVolQzEmIWLqW0f9R4uLCjXyaN3pFPFz4qnwlaG2qmp/M2U7b0C/f/vm2HOB49nHFoQFJVswbf7suB5NMgqCpXwfW7pHi8Nl7IGvMn634+UG+hgIt+c4ETCU1neHZn+7JfAXVhEBZxvNuWLR+OnSlt1K7ih58qLQRaDtgjVWRb9iRGlw6Ga5SSi69ZB0daUrDLqPmjkKLkhHXnBf6DaEaHYrAbQ8kxKP251n6xI6DTzaEG+7TCd/v0a50DVZ2CKtRlMwRM1+HFmUCuaIWDtyFVQ6eUxClblMi7EdBVmz3wSs3ECpSQbYtHik2yvaUuHDoES16T4+lQwGoRnfKHkJF7EBE5gQ8adjZAU+p936G0HRdXox7FQnqt4qx1rBzLLitVEhasPlKyTVSMGvZprCl3a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bprm_revalidate_files hook is called from begin_new_exec() right
after the close-on-exec files have been closed. It only exists so that
an LSM can revoke inherited files before exec_update_lock is taken as
that may block on the filesystem. So it's always called from sleepable
context.

Add it to sleepable_lsm_hooks so that sleepable bpf lsm programs can
attach to it. All the other bprm hooks are sleepable already.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..be9a1d04ed3f 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -324,6 +324,7 @@ BTF_ID(func, bpf_lsm_bprm_committed_creds)
 BTF_ID(func, bpf_lsm_bprm_committing_creds)
 BTF_ID(func, bpf_lsm_bprm_creds_for_exec)
 BTF_ID(func, bpf_lsm_bprm_creds_from_file)
+BTF_ID(func, bpf_lsm_bprm_revalidate_files)
 BTF_ID(func, bpf_lsm_capget)
 BTF_ID(func, bpf_lsm_capset)
 BTF_ID(func, bpf_lsm_cred_prepare)

-- 
2.53.0


