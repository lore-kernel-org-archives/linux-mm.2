Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E939C606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YliFQOuH
Received: by kanga.kvack.org (Postfix)
	id 6B6896B05B8; Wed, 16 Dec 2026 17:48:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6409F6B05B9; Wed, 16 Dec 2026 17:48:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52F6A6B05BA; Wed, 16 Dec 2026 17:48:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 091FA6B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:48:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4CF7AC0131
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:42 +0000 (UTC)
X-FDA: 85551337284.17.DEE1D23
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7C4FF20011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:40 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YliFQOuH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3RhUjawgKCF0NO9Q9IN8BJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--stevensd.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3RhUjawgKCF0NO9Q9IN8BJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--stevensd.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797461320;
	b=DcpMVxKvBLmE4B31LGRRNggOlbdE9dQGZg8RDQtIqIW5OFMmlD3YHd7S2XrqQ20FxNE1Rp
	LyP6RbZD2KH91cqtcYgcjkWIIKQtqZvm9qf0CdGV2yelOvb+2lvn5Se0xd/GKC54HFduj6
	6ivKzbJAH6QIg01sirOQY4+ORw1JFL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797461320;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=raqBPvAhdXC9nYxFvwzgvNXZIK7RJVnJz31EkgiNu9k=;
	b=fViRM0PEC7Wu9dkIj6AufGqFwiFBjCnh20DVOjYOi3BF2LrsPJEcE4nJN/6JBtkpvnsUIE
	R+6mtSDBzLjKAE4hkLa+pvQHaitNRO8O4yE/x2TWNqwIV/8+/dWQkNV7j50rqIBooGvmea
	ZI/OgqmHDAYu9yTlNfslYDrTxIqDjXw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YliFQOuH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3RhUjawgKCF0NO9Q9IN8BJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--stevensd.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3RhUjawgKCF0NO9Q9IN8BJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--stevensd.bounces.google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b620482f7dso40192c88.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461319; x=1798066119; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=raqBPvAhdXC9nYxFvwzgvNXZIK7RJVnJz31EkgiNu9k=;
        b=YliFQOuHnLvYG/C0HCxqx4ffVJ7rHKU77Rz7T/jcHlbdCb0krGT8yFzRrGWU6ILSpu
         rsplfGIijIcIhXwfu+DAg2l9F8YNRGUgYuwVS9vZx8Yy+Y+ks4F4Fs0FjbIRSbvyCB2t
         yNkQ7xTF0pqzGLaMG9SROx3gP96UKUeeqwUZVxtTmRnihRz40hM0fuM2lif5cY1kvuN7
         R82w/nB14r2ZfrDdKdw6ZRdoHVa/BPgqIqhIEBZYVij7TVkA64uS2lSI+IwEhLFBTXo/
         IUmq85MK7AKSVBDfGD0Bvf7b2sAYr8YekVeHyNNu+F+Je8KsFs0XS8NRJdaHyoz1lDY/
         YIQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461319; x=1798066119;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raqBPvAhdXC9nYxFvwzgvNXZIK7RJVnJz31EkgiNu9k=;
        b=Kd3fQydYrKrMn0+MJszl7bWcVxnrDp1avJXoC7uaZfHJKQ+IxuNV8uqi5njhx0pk5Y
         PuiyNVXso79NdDQGbioWU31PogD+KZYQAIX2xdikTWlECzCnUgYjzl4y5OnOTXgs42EN
         ld7RnT0DTL+RX4nfEaghyZLUu/wC0nQ+AHKDzqcNzb6jBh/V70DKnhUM8bQpSdZGjOM2
         m+68Ch94Lm3wNCDiJ+tJRKar8x+iw7eaApuf5v/7dChDpW3eOSoW7+/p9wb4JY7SaRR2
         XE33UuA7+Je9aAWt29mtiv/KMVS2FK4zoxCdQGXgM6TQVR7bj/y///JqiqXUSZMLZtRT
         091w==
X-Forwarded-Encrypted: i=1; AL+hErGuZncipY3h7xTpEttPyzdVXQqFJwl41dzs8EM7mQX1hWkO9QdaCA2KfKiD/IJwUPc7SY/Iqiua4A==@kvack.org
X-Gm-Message-State: AB4q+uFPiB3ueLk29bGV7TMU84nnSqQz6mdvowP45HCsbsEL1lWZj/6g
	Hb/AqnT9BZwO+4dHQKzBKOuVU11JWOTWhjITAG01MmJEzUwXgrQ3ZmkXkTeSycuPo01GCJhAV9T
	Dy6kJCB7/fTFy4A==
X-Received: from dlea1-n2.prod.google.com ([2002:a05:701b:4201:20b0:1b9:56c:17f9])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:e42:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1bac4e3d683mr1420400c88.0.1797461318870;
 Wed, 16 Dec 2026 14:48:38 -0800 (PST)
Date: Wed, 16 Dec 2026 14:46:55 -0800
In-Reply-To: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797461310; l=1061;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=cywbvz7Cyn/P/8oo4mzm9l7ODhEE0QgAi93DAoJQTH8=; b=IoP7r0Vl73xvjkjLrp28JPMrGB5Qdk36lKGiDh4dwmKbV9ZWStpQFJuQuwczMbFXTYMcyKs1K
 rxYXDKKc3rRDE/ukeY+vcGb8nbL7UF70VHli86N1L3urTfcryVnrbry
X-Mailer: b4 0.15.2
Message-ID: <20261216-fix-kswapd-v2-1-0e72f8810727@google.com>
Subject: [PATCH v2 1/4] mm/vmscan: add early return to kswapd_try_clear_hopeless
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: a71ui595z5acgsnoa94hqfzk6d7zfd3a
X-Rspamd-Queue-Id: 7C4FF20011
X-HE-Tag: 1797461320-221179
X-HE-Meta: U2FsdGVkX1997ka5Oi8SmR4hBFHliztK9BM91sLzRO/AxWggTAUc3nlHz/v4T6RHs066KWFFVSGv2+G2gSPhKsTuaKADFzoDCG4Y2IGlmhXOyjwHzfLufo/Xpdfrw2djaZ2vN/UIXKqGkccxblENGCC1HTgHfUztxjJYrY86n2ylgbapwkYtbsBPFnCapsMV5pzjyusFWeCduqqWoKhOzw73AS/qMJMhOkQahQrRnwIgnXtscwg0En0lqSX6bIC3kjNVfmpMq9H9QL8egi9rCaQpLExtsgy8wHx6WxNplnJMZ9zaG1Lzwxd2BNR96JIe+v2PzL+oF2R0rOQZZdRl5QxbK/B0r8kdeFY91SYW5tPEdsk/5X3OkuPi0yKoFF6i4r/eh8a2yI8ZpFoJe0ZwGI9Tl/SfCQqG+ZUbxAntePDE1FSL184NRuTbt08SfnfU0vQShUMS+LSeLhrEjRFZHkUOVWRj0wUulqVZPYN1XbnICC4949nP+vnjB+HwuSV+IFKl63Css+FCJwRiSOpFfHHtGbM91TjU0uvyVTQ52dkl69O8pBOHUDy8EqJHE8uw8LYTZrAy3yNrn05WN4bgoXby3IJYLSTctLKr8yCsD89vSfzV5AZctb/NDot6ej4x2yYZm0zgjnuFsKwJfI7+YeAKPoOvnjnmmBjhnXVkY2uSHa1kVrFuOkwbhnCtRc3zwjnyEiZZ5Apg8sh8nqdJdo6yVtwS6yaNehXy35RNMcXTABD7aKGyzox84b6VxuNnoq8KJFA1SFREaTXLwQMni8pOGtgjgIB8MukO2uSvzKXY7Lq9Rkl+NJTuhj7eHeP7pfhEYervV2j/954AdOf770ZQ1jM853wFADVp8S5N5qffV2p1b/n9eKpTFUbe1/wbQEIAcGs236KtY1xM1JdK039OHf8ahxw+QI6zfDakQqY1k8yCuJ2oZaOElLHdgNB/5F7g3KKLdpNpLTjGvmh
 n2xtcRUb
 uDl9TaFK/Ik3WaADMxqK1/tUXz6uz6fIQ2h2CqMIkvxNu/fXmdg7hlIe/Jscrr3WkB24E2Al50c80oKdRiiH0zeMbYT2N8omMcCdGzZCdEhzgha0W/KfvOucYonJ1NPkJW0SJNKNnf+Nk6DfEzY7BBieOQBPDLjvLmrMyRwOAUPt5MhUunJ36Y/t5r7anJ1QwShqKWjYNdzz5QMyO5yzGpOPwXPNkzpbbGlj7NMlFCXhiy8vZmdszHGhY4/Lh5qMk4LUPBtsU9trItkWdctkpLFptBfKHR9VZCQIKRXwT2Vam/LxQ02wJCT3x6IngOjRZ1YkLvFhIUGlPm9kOFBq1IDKnhc1GmAxkVG604nsVlDJwcDBHsofSBnfmpUd4lXfK42o8vRRqHcTxiHoqsMZXRU/Xg+N0lWyK/izHDW5cZUE0Rf6BP5knExgkS9OP0QA/3NdMdlGuXP26wxR245SmfciXczJTast/EZU193VX9+DqdL00DkqwKxoQZc7I9L0YcJaZ5yNOgWsn1VZuzX0xb5b4G5Zc6owj2ymzBp+5y1ED0N4KVyKsgiZz4S/XfN1j3qoni+7M/4HI6kI4+9tqKIrPoDt9CcIyNSAA+JE9WOFcX41nwQDVLdF2XYV7bvJkGoW+9u6sBV/zFNLKyCE2joRuEHgmaZOinOVKXGHH84IpK3OpmzeiwYcdLZSqEteq3LcrInGTYpaVPlZNMjPZd89Il+xa50ZhD7fPyn3oS/MK812DQy77hbtCVq8GGI6Dwk4oS5ZshXBtjMz/sWJQyfTsZM/Nr8Oz2BtikYPx1V2REU/iJ77OfKuUAf98S65yUbr+qyqtYWVqrFBfWopPEp4JTx+5BBABCH7M
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When kswapd_try_clear_hopeless() is called, kswapd_failures will nearly
always be zero. If it is, we can return early instead of doing
unnecessary work to decide whether to clear the state.

Fixes: dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset from direct reclaim")
Cc: <stable@vger.kernel.org>
Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/vmscan.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..bdd34e96cf6e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -8149,6 +8149,9 @@ void kswapd_clear_hopeless(pg_data_t *pgdat, enum kswapd_clear_hopeless_reason r
 void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
 			       unsigned int order, int highest_zoneidx)
 {
+	if (likely(!atomic_read(&pgdat->kswapd_failures)))
+		return;
+
 	if (pgdat_balanced(pgdat, order, highest_zoneidx))
 		kswapd_clear_hopeless(pgdat, current_is_kswapd() ?
 			KSWAPD_CLEAR_HOPELESS_KSWAPD : KSWAPD_CLEAR_HOPELESS_DIRECT);

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


