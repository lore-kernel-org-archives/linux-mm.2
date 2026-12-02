Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 260F9606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:16 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 3A52E6B0654; Wed,  2 Dec 2026 04:55:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37E526B0656; Wed,  2 Dec 2026 04:55:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 292C66B0657; Wed,  2 Dec 2026 04:55:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 073986B0654
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:01 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 923AC40223
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:01 +0000 (UTC)
X-FDA: 85498584402.09.7975036
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf19.hostedemail.com (Postfix) with ESMTP id BA73C1A0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:59 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf19.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205299;
	b=tpyd/Ue6w47CCycQS/FvjiZbdAgL/wuT/JQ1c+OErHm+G4VjD3rYrnfIDGanWSm4UR6svS
	MfPKv0pIUr1Jwgs39sJ0RqW6mWNUuUzmhcX5BX2KZtCUGpEd2xAVPAJB8tDQpFmJv+/AGU
	ERgd4cb1PxMra05lghIdh20G7XxUr5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pyqTKmm5XBbMYJkB5SH5ritgMPU91C00gU303z4QyAE=;
	b=04DiLLWPR/r0pGMUR/chmEObPgZaAzalQC5IUmJyu+sW1h0PNLqPPK0qyrLNpts4w7lUAd
	ufyfpfZ9psEU2/tCOPgl20PPrQU8+ZaML8Iu8voikEXIBRZRmZ27SOsK0NqCpHDAnthqXm
	7UH/6FIo4ryo1JKMDM7U3uGpsZgvVRw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf19.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so102930695e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:54:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205298; x=1796810098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyqTKmm5XBbMYJkB5SH5ritgMPU91C00gU303z4QyAE=;
        b=Nyt0+58IXhzf62k9l0kjBo1WmSRzj5UOoc7AiAMgxvNrhaX36Q3JsLI6cFOflSJPg2
         qqhCrBcQzHkL6tt7E0Sfk+LanRDxXaUkSwph4ZlwyrM5LmC0+4nNbcdgmgsyBNlCzRiJ
         MSlfmqJHBbPPRMtLn5ennREDfSxC94AlaImdOa5atDts1MJqeaiR0uaWSTIG5ZR0+w46
         IkZqbxPoKcw3S4uBVqo5ASLAOpwly+do5Zeaeopj3VYsL+TPy8l0t7eH3RuAxjsWA3m7
         WDBCC4oR/Yixlf3jiAx68OnAF/+ypR8UHm5rOT96WcaSDI/lLaysSQdMa/51awJ9hfw4
         klSA==
X-Forwarded-Encrypted: i=1; AL+hErFUzSBrm3eli1uvcrZUMveHhMxvDBGc4HxhlzR8+8kaQ7f4st/Sy68c+tyFW+dZNxWXcZDp5sbI5Q==@kvack.org
X-Gm-Message-State: APuU4Z/QLWifp/VcrYfrCHUO9oKq4ni4DjTSmhyMKWpPsipCo70P+q3R
	PhDXkLRPmLKYIho93vv2kRtsNA3G5ENSQGsckLVWQXTghaZAQK040hh3
X-Gm-Gg: AZFdTZe4Gzyvt4NQvO98HAnFrT13SmfJaLdpCF3vKNA/71MjQ9yNC7mGzQso4ilkcXL
	QL9zM8RfGhauCfC3yjsy0EYsZeslvPyhN1T+KzxU4ruS2mQEhOJhePNNhk89oTjLIQfaQAIswXe
	RFJXAiHduiVbaQ8HOPM6tb58YthlJoqv8opJKZMiRf0uD28gr+c4oY4SmM3Gd2ra3rLkvYVhYY5
	T/DLGxzRq4aEMQWSIonT6lLNVvDGaBymz6xZZyFtyVV4o/rmm9PrUAJGyI8U1e5d848B4So1G9B
	CfLcv1XJytFqxZqk4PDarJhnrCN+9xlpOlpR4sn0ztTag+rqz5hrB4JTSjcWXa60F6v1JxgE3UP
	VaJVo0YUSJD0HmTYjpwajMQ8KOYdgLxzK/MgGuF2kFT9auU8W1hKtUhvl3ZIyFRFTdf6FHVid1C
	x6TOkKWw0AHakYyzU7jAACXOAZQkhQNiBkTlH74iRR0DVnKvhr235ZCIgYn8WLIpAjnrhNgX3t+
	0EV7VAmAbVb9mw5QzL0pA6ByDKEFQeOkwyBFE66o7NckC4jlkDX718BHzE1n4jjh1tKn4VUww9K
	ngM9sjlmqb5hlyek4FCdBQR0Y7+if3uzuarSWT1z
X-Received: by 2002:a05:600c:b90:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bb8892cb02mr771654075e9.21.1796205298349;
        Wed, 02 Dec 2026 01:54:58 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:58 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 04/10] mm/oom_kill: ratelimit memcg OOM reports with no victim
Date: Wed,  2 Dec 2026 10:53:57 +0100
Message-ID: <20261202095450.296675-5-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: BA73C1A0012
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: o9grdxgm7wwhe71qra5nyhdz5hdof9ek
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-Rspam: Yes
X-HE-Tag: 1796205299-761201
X-HE-Meta: U2FsdGVkX1+HHvJvil4D7+gRig+kfcopCQxycmEKuKw7Sf5O9oR0xX2yr6NfQCTGcPArZkBRkh3d0gS8ZDuxfcFFRJkInP2eRXpEjYXX0WlY7nmv+QrFzhLX2yQMYLfaiSQk1be4HXG+SaAzJEgs4ONXUp/rA2r23IxIGYOFOlFoI6j3YRpmNwFk3b/iPZjXiBZBD04cl/j+h88zOXabHrcrFmd1esGMmXCYbbSl6QAFd7Z5tS/camvFKoQmgZxVSkyvgsLYESEYSflq2nB/WRi7Vhi1h9snJ5HF/Q76nCJxt5kmutJSaQrv0dakoRhswkOIqcit6XucF3zgChJR/oAgtJaTIQKlBcjbVm8q1FiF5VQJXjfQDsKXpXAYBrlOxpdxkzfBuarwUg+cG9u6NyuVgW1PgscKb7VB54AKTtaPGvRP3E5aPa1YI9YE/NaGt79yk03t5ze9W+4xtqRAmLztPTNZAzId/xCX1UZChx3bIzhCcOiotDrzIiWrQ3n80RLslX87rx1ebuLb7TmI2GGqJMsgIgx4wqC3xlFFBmq0Iz48PpK5BdYEXq/n8p92cQCiC3Up3kz688tje4RNqavfneol0QMk5R3/7iwR8578N79+LWgI/DCIUYd9C21Q+ao5SmISxQDmUunxhv0wtaHslvUS0d+tdVHojibhIYFsk3mitDymnrh8YCJOjpAfuOjEa0OnOo4N4JH1AqyONsURlopuZoD06HnhgFwfyV8J5FRlVG22QfpSa2s0073PL6WQkmX+gCqUnk2TMCEUXq6Mz/qeh+WooRsox4FExVvJQHnYOjJanZ84mBw4PHIwuNp40rQCYK7AhcaDC4mFdzGiMlsFdS55IT6+2XJgXQKfOescRZceIbVsZEKcj5Ryl8+u7oDAVFGeyVONad+xc90fE3b5bvvZ8TILMVBSvTuvq8TTMPfh/sw11MBB/Cr2MhgZ7aOG1/XAiAsZMWA
 4GVNj0j2
 A6JWuQrvY4mlpElLAMbUAKTDUN2NYmwuHDSTBJTY5jXAbhOciz6XZDrpK7sjyOv7VANsOoRCBVPm1h6WTy7DJjAXg0PZrUljpQRXLvmPmexHSAZn0TaiKf/BTLuhlMJKYzJz3J07D5NqnNyRBHvuG9h4Ef9wlzeyNYbw1q+l2L2SZIVauzFDTbIEXuswxaitHTugZK3375jlfFCAmQObDK75weiFNZvN+lO1dcVWMzUyJo+XHO/ckvzMSTp5X1nPIeHG22F58sFGctjOuWaz7/r0SoXg1pPW6FmGuDLjCP8yV4ZTtxuK0wpOUXgG/JpakMwhbSv0V43IjLBM3qgSJowlIAhiDIMezbyPCURh1U6o7hm998gVUtoe7kFIX4vLyJS0UaWrEIn+x5OSVtXX9Q/DMD9LfDqzb87wBFBsgvjxzOcC8+yPU3j8T9MpLIGw2FsyWNn8BNdo5h0C/y8YjBAAkw1JqF5No9jEwMRRX0Rw/qxi/Jb8Ex9+X+lVtbv0f3o8OAxSOjRv91ukxSizB1u5eZK3nCFDjiU3UxBLuZYs+773K6eGuflxzHYUVzTug8hBpKIkmm0mIA5W+AD3Fik2334difqkCXLf8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

A memory cgroup that is at its limit and has no killable task can flood
the kernel log with OOM reports, and delay the OOM killer for the rest
of the system.

When a memcg OOM finds no victim, out_of_memory() prints the whole OOM
report and returns false. Nothing was freed, so the next charge that
invokes the OOM killer, or the next write that sets memory.max below the
usage, prints the same report again. Each report is printed with
oom_lock held, which every other OOM in the system needs as well.

The fix used here is to rate limit the report of a memcg OOM with no
victim. All memory cgroups share that rate limit, so a cgroup
that keeps running into such an OOM can suppress the report of another
cgroup. If that turns out to be too limiting we can make this per memcg
but there doesn't seem to be a strong reason to go that way for now

Fixes: 3100dab2aa09 ("mm: memcontrol: print proper OOM header when no eligible victim left")
Signed-off-by: Chris Mason <mason@kernel.org>
[mhocko@suse.com: reworked the original patch]
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/oom_kill.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 660ab39e1df5..7c97f788501d 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1164,8 +1164,20 @@ bool out_of_memory(struct oom_control *oc)
 	select_bad_process(oc);
 	/* Found nothing?!?! */
 	if (!oc->chosen) {
-		dump_header(oc);
-		pr_warn("Out of memory and no killable processes...\n");
+		static DEFINE_RATELIMIT_STATE(memcg_rs, DEFAULT_RATELIMIT_INTERVAL,
+					      DEFAULT_RATELIMIT_BURST);
+
+		/*
+		 * A memcg oom does not panic, and its caller goes on. A memcg
+		 * memcg with no killable task gets here with each charge that
+		 * calls the oom killer, and with each write to memory.max, so do
+		 * not dump each time.
+		 */
+		if (!is_memcg_oom(oc) || __ratelimit(&memcg_rs)) {
+			dump_header(oc);
+			pr_warn("Out of memory and no killable processes...\n");
+		}
+
 		/*
 		 * If we got here due to an actual allocation at the
 		 * system level without any constrains, we cannot survive this
-- 
2.56.1


