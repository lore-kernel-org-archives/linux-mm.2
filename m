Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2198D606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JylUSA/6
Received: by kanga.kvack.org (Postfix)
	id 671D26B062C; Thu, 17 Dec 2026 18:32:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 623E06B062D; Thu, 17 Dec 2026 18:32:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EB106B062F; Thu, 17 Dec 2026 18:32:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 142C96B062C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 92934A7FD6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:58 +0000 (UTC)
X-FDA: 85555077636.01.69BE117
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9FBA6120012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:56 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="JylUSA/6";
	spf=pass (imf29.hostedemail.com: domain of 3J3EkawcKCPodictfqpiqqing.eqonkpwz-oomxcem.qti@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3J3EkawcKCPodictfqpiqqing.eqonkpwz-oomxcem.qti@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550376;
	b=Kn4+QTOhLxPeYyubbBAGhhSNNBAP2gPafYzDVrf8FkUDCKdI/H1IHNULHOxFTTkpf0HmEL
	Rx+e28HL5E9KCQ2ODO910359qN0ct6E3plhxUKMrtI9af/gXKu3XIJNtzDzKzZK/0lh4tW
	is2hejDLjNeL4TkB7rWstYEG09Npvwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550376;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
	b=F+OIIFePl5teiHAxjElN+1BI6Vxyg9ffx3GGtxLEMEIsOwuFU0l2Lpw5UTRrhOrt5X81pi
	pJG21Hr4nXR/pQbX1/q8bJp85gGgLIC2FEjPhHiV0VZQht6nVBszBvKa21s/6r1Ndj5HCu
	6qDiqYG4xm9ucsx+btclEUFHKDKuYmo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="JylUSA/6";
	spf=pass (imf29.hostedemail.com: domain of 3J3EkawcKCPodictfqpiqqing.eqonkpwz-oomxcem.qti@flex--bgardon.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3J3EkawcKCPodictfqpiqqing.eqonkpwz-oomxcem.qti@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86444ed2eb4so766278a34.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550376; x=1798155176; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
        b=JylUSA/6qK754XXHE9Pfy5UXeA5FJvdWbPPeqPzKrUQaeA1yCVsWXUwE0OGYC33aha
         a1U7aeXsdCHGQEKF+VaL9ZK7VV4FEOGV0pBSvihDFePxw4E864rVOgMVF7zhZprppWxE
         pyN5lY/3lijdEm2SAiO0tX+qKaeJQo9+aquQMdEif0j+erdYq/H1/RGLbGsHyMxfP7nd
         XS+qJwN3+xyR1nAK/kz9A/U/6HbdHHzLhj8U0EkEZtNstwH9Esi4Lb2GHFNYTwtQWoew
         xf7/67YfW+aIPtYaLxoj8lJWe3aOU8EVxV0E6J8ja5yle7SbKZiuXBE037LMbibaOonA
         2PuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550376; x=1798155176;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
        b=WzFDRMnEmI4rbHRiRmTvqGb1fzdIfECCtacUSxKmIbedYOHvAehvOqDl9pYKMkV+55
         Q6DEovQjOuKYmXwppiAGIHPZcCDHckxliDEHyOrD0dsqTBcW7+3vUlkhYrdvlN2Yleqe
         PxTOmMP6yVzS5JdUEzHBtdjVLTE1feNbbQHLtnYTeoGKgIlrIDZZbfgH/5OQedQXJnt7
         bIhOK5mT21sDmK4pqO9OOCBkUSPJTUXUkQCL+9S+WtIn+VxSfRX525CnINRD7nBhf3mr
         mVKQT80RGjn6507zQI2yG/KjrQd6VK6DgKjBmHwFJYunnNVzTUulOv/b5u+htZzykqBM
         ZVHw==
X-Forwarded-Encrypted: i=1; AL+hErEiUBF8N9YBHzL6fD6COjYSkC9NvKf/tue6VOcbpXvYqcxXSY0l863iMUYR6msXdX+/pd4zN9dMKw==@kvack.org
X-Gm-Message-State: AB4q+uEKBoMPUs/HP5U7bH0jdOti0VYdreXqx9+q8juXjrtIq0It+GHN
	aQqHeNZAioYVvp8SVJLj139ixkrCg0hP8Fu7MalSdJL8Qq8xQ1B/KHP1iXPCetKdTAleoYI2+kh
	0MXOOUYcwag==
X-Received: from jabgn24.prod.google.com ([2002:a05:6638:2c18:b0:61c:b6b7:f372])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a28:b0:4fa:8d48:3a6a
 with SMTP id 5614622812f47-58272976e91mr2818171b6e.18.1797550375304; Thu, 17
 Dec 2026 15:32:55 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:56 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9e7847d80bd7df382289951d8ef34c08a35f1276.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 27/36] selftests/bpf: Enable CONFIG_PSI
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	JP Kobryn <inwardvessel@gmail.com>, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: xnkn1m94cdqwt9ftba1fmwmpxkpea81k
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9FBA6120012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797550376-162284
X-HE-Meta: U2FsdGVkX18GLI5RN/RjZzuModN6NEItY5ElC0gUWfu+DC7pc9srXwStgDNZVFwVk4Eq/PWUtBFqCUbbApt0QuHR+qsTxD04GsBlf3ruBjtohjokre+6IDxKZgsC6uhJ0F2Kv/RlGxUjIv/+q0FyzWp208/OubK5j5f/opENd5qKu7YZHRVKSFZwCXSKHlVhr9pQDFy2P3G4OSQJP+czvFpcbrEsCOdn/UAhOkZqmtotd1iaBhPEcu24Nhm/xxtWtDYAxM/R3TH7e1QeqJyr3d9Hc2639L4CDALn970Ii+bj4gPKHZOzUdEJ7ddk+Bkh3En2lWjNki1dGB6K0aRu+/UemxR/SglRIBaXhHEPHc7dkCxv1vSsgWqM0y3MFgFjh2CdxM8iFURcYZCZhNgUWTze8tpr0pmX9j/wdPXGwc4KqyyjSg6H3WICZJ2Xi3iyr7rUQKjfrvS287s/v2C6wHDehXd5MwzBUp9tSQUovySR+F+yH2xP0y36ubrwqGi5Ztim/xyEUUPgyna+9ZFR+J9deVO2OqBt+Axy+3Kg4nciiokP2RqL3y4ksrEZhoRVRu3Q4VMg/QaLopi+PrLlyxjJ6/12t0fn5QD5XkErjpq1/oB4M9DyxurE7luCUNodIM1UGA6RxZ/B7yVPMcfXGulleWkzo/WclmntUNO6aac6N78GAEOpgsGKgyEKZZkg/KfvzSKyH2RY0oyrRNvbjISBGdxT4mS+hwGsz1G3uPdPUuhBlbGupnWhdJiCYLPtb7oik2grdLYtgejx+WFgLlNcb/iWFjPJbMWCEgY9YcshSOAnyhqMRt377CnWW1IqsVLhMYTno1PAmoOUVKLcguWw3CnQnOMhdTCzlD/wcUjejfX+WT2qbk64KYS0ck7ib7PSohowxrzei5scqEkmIJSZrNank9JBhaRydEJNHhOoTnOT00YtYombzn8hSYKYyDdOrRMbs8spnHGuPRT
 B3hHhjjn
 Y5uxIPblQrcBSyUNvkWRWaKKa5QwGj/Qdzd1NpTlBboZWYlr/Vz7XbK3iEOQcPF6DDV1ZkRg8igK9ECfpV5YCJBAKvSh6BC5lRDatand/zfd/fxSSe8UYellccumDL7S6DaxlRSZ3dXHdUQ3B/cOf0/9UX1Bm2LF5+Yjl752JU840LfJ7wDNdN2DcZA4oKBEfRACNnEegPHQ9MVmjukB3cXJrO7TFjYlvAVmq+X9Ksh5IAOyCEtNO/p5TTpl1vyij7KtUuVxSRdymNEK+qYpGocG9xJH19w/sPc2/aX6Qi3MqGmxJ7T6Oj5RFDWCXG5F+N5+4Xvxl5sZ+QsqwBCkaT/GI+TExiDnK8lbPfwXrEDsRcFOPvMuvAjRODN38CQfXXX7uQ4/tlPvxkGRdnZmSI06EP0UcfbyrxGu1pJ4Q+Tnm+1N9/eCqJ9ejXlUjHjx6xiXUEq3Cav30nEPwzIIMnM7D3FW5AlSOczvVy36a1opDOEV5+QZDdF8cR4i0FMk+haqedt9KU2YXv5bDbG1knKUiTg929yl8Zra5eRMFAZhzD+8hWHFe5IGJTU7OKfCIcZFwwQ7LDThb12hrZt8PogjQLed/KO/ye2D8ZYZD/IgCi1+aeC+AT4NyuMAjbUn6DsjwYSXQMoWO+bDPpgkK20wIAdh5bKZZX7rp0Rp3fyQXVCtKTb6OdlYSHsZWN6uUevbcjtZK0wZ4IWYWSXKGK2JxAhcqhMRSKAs2IqJIfWl1RJy+XEct5TkLHdKVKVpuaNkcbDAbzicmCsenOU1H8GGbmsf2JrKAp2Z7PZ+u8/ehlezS4Rf1TbgOqflb659AyDUzn2lmIDKd9uWqBJTC1drIzYWYtF2Ba6/ZCDc1j3R9qF7BEG664yBIaj1Cdw7f8tOwnvWpZnKCeHKJuCezcesJajzDFSbhAxp3x1UtiHVJJfi3RA143QE4mu+2PIGBapH1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: JP Kobryn <inwardvessel@gmail.com>

Include CONFIG_PSI to allow dependent tests to build.

Suggested-by: Song Liu <song@kernel.org>
Signed-off-by: JP Kobryn <inwardvessel@gmail.com>
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Standardized subject prefix.

v3: https://lore.kernel.org/all/20260127024421.494929-17-roman.gushchin@linux.dev/
---
 tools/testing/selftests/bpf/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index fcf6d71287a9..6ed35468e892 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -124,6 +124,7 @@ CONFIG_IP6_NF_IPTABLES=y
 CONFIG_IP6_NF_FILTER=y
 CONFIG_NF_NAT=y
 CONFIG_PACKET=y
+CONFIG_PSI=y
 CONFIG_RC_CORE=y
 CONFIG_SAMPLES=y
 CONFIG_SAMPLE_LIVEPATCH=m
-- 
2.98.0.rc1.299.g237ac43ce3-goog


