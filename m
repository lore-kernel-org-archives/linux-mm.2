Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9766606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Wumpqj8G
Received: by kanga.kvack.org (Postfix)
	id 8A3106B06FF; Thu, 10 Dec 2026 00:54:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8547E6B0701; Thu, 10 Dec 2026 00:54:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F43B6B0702; Thu, 10 Dec 2026 00:54:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 41B1B6B06FF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:54:33 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A7AE440626
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:32 +0000 (UTC)
X-FDA: 85527008784.15.22DCD22
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf06.hostedemail.com (Postfix) with ESMTP id D618A180006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:30 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Wumpqj8G;
	spf=pass (imf06.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882070;
	b=k1XsmPIT7+9PtOWYlCjQ4nOouNLbjHdifLC4Tscfy3T7MvpJgVPi49jwZ8S/lF/ppUzVjn
	Ur1nJ162ZOPYqW/QPC7BipNd/2Xakfr7PR9/uofHwqxZjFxCSdgYkcHPTrcztb3qwPQETB
	vByhxa1tZd9kaS+YpIpY/NtHGJSo1Ew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882070;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
	b=WmlPEf9uHJ4fID08UYrTCDjwZKzWnpiACceIjoMWoyHD8WJSiunwc/KivhXp3u25gvDwxs
	jtOxK7R8u56+HIG43j405vc8UEdQ/4cqOZxPOU4AIrXzSLuweJU6+L7j6R6Y/A+hZ/0586
	gG81tfq/S7dbqxr4F4f+Ac7VQtz2Sto=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Wumpqj8G;
	spf=pass (imf06.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so3521839eec.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882069; x=1797486869; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
        b=Wumpqj8Glc1QCrF8ogJCLcXTSbwXr+jIUJvRkp11Ip5JWM/hpFXPIUQuWNgV++Om1N
         CDVzwdr21plQzE0N4WnqMd1TBAYJhZfjXL2kylFDzSTbw3dvvzYRXG2Jdu0vkhJZYKrK
         tnsddfIdInQhsneAI8REFP7tNmJaokeYqjvyW76075CdvA5yGp6L7vNpJJdU9hBaIZpi
         MbzqM/jWsAl0s5wAAi6rCS+c18mCPNeZjsXt8jvGmbGdUclbJ0L7aC9rnpw6gZrXcIij
         davHQWdSPMPgjVbbBO1wqWVUr6rSCoyKZK5+rBRwM6H5F8BDb9nuv4+JkxTF2qncpSBc
         kyDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882069; x=1797486869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kbVMSSP5VGrr3O3PVINa+4Xdlht6HWUpTwnDoT7Ty7s=;
        b=DMmvR0IBbBS7UzKlybmt1zmmPGjRUYL7+dKlpeKkh8JWQ8gD2SRzvc1WocCAmSwqNN
         JzOsOQeFZ0socoVVSzUUHpcNkxZw2iEQSKZFxNWKzPlxv1JWd317gAAAdhbEgdme/CjZ
         GrfwA765U5ThcMrpJxGkaW2sC9OhP6F/4GtHVQJdJiHym7AxCRDS+cpVlBEzZJei4NaI
         rQZewjrKMBbavTrC5U9GAP0+I3KwRnNYT53tfARAzDFa6rjCerVLst9SU1tteDtHXxLI
         L8bmimlNJSZs1Aan0/EmP0R6ZTnvHiG6eNXYs3wKVAJTejEbMHi4vsXeWmqE/NTAg1CY
         9NPw==
X-Forwarded-Encrypted: i=1; AL+hErFgBpt7HUkpERxJyYXsuh1XdTV0G2ux7Nqtsj4Lrk8wy+meYaqmn2ewkQoPbPJ262KYx/tjDcantw==@kvack.org
X-Gm-Message-State: AB4q+uHvC0kCWtEW3e0oUYvRs6ooBt4Z2Kpld47VMKF8tNrmBtDhPEfx
	XHHO7xNaoeCx9R/gdgiCWyoMSJL3C0eo+4HpQZC6WmUEMw34kbO6Xvrdf+RnHfq32Fs=
X-Gm-Gg: AZFdTZe05u7fmmyTbQ+roMVkxvz/+dAGLGd6IBvT4IaU4GNMnirYO7M1/+LVEBZ6de/
	GDnZAx1Bry68CUWw/9A6S/rNchmW96nA2ZqIGxIB+vDk43YNDDqzFCts96oWshajo7H5C//1Vh8
	epNR0miLsemisDzvX+Mp1ZbkAmKipn76MH/E2cOQJv6fYqe45Eqao5TOMx0rtZaljDBLmOXPIaQ
	NbbpV4IyHZJ2Q+VyqJQNBmI1LgOz/IxtKJxCP6TpXJ75fP1gKskqICb7ptTICtD0+rxFSBLp5PN
	atpW07385T37hYLi6jSAQZmZo3lIU4DVXfaRsCZ+NnQaEgb0AhmZ/g4SfLneCqUnvXYijY5Hyzq
	90MzYf9I7ZGZHWfDCLQNXTGdtjQhUgaCkvqkePLXEvdgx6T2Eiw4uuM4ShJ9KlsyMS7O6n1P4ms
	fKQEcfVHVQkbkmd/cnKe5se1yMsgoeYDE6TuwCIuCWiu71fUM8PsTKhArd6OxOLpbMkUGvQBPan
	TDUbzL3o099FJT0c86TZNJ4YXiSZEDqoHDCV83LGyT5DbMtd2ousFFBSSVXsdy5FC5wSaHKiv/c
	ZBK3SGfAIzGFUir2UIcRGOSGSqQGvlbe/QlkfZE+/aa4ch2ffL82Ks6KXvNddabFG+/p6mvXRkD
	l0QxWxfYz779N
X-Received: by 2002:a05:7300:4f26:b0:384:b001:4350 with SMTP id 5a478bee46e88-389bc5418famr4692350eec.24.1796882069089;
        Wed, 09 Dec 2026 21:54:29 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:28 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] mm/kasan: honor page-table allocation orders
Date: Thu, 10 Dec 2026 13:54:08 +0800
Message-ID: <20261210055409.21985-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5mimk4ekpdmsqorzpf64ok57f3hd61zy
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D618A180006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796882070-520102
X-HE-Meta: U2FsdGVkX1/tkyD80Dm7k1ldoo8fUbtKCMDkJ9MWsO312VsqcZz7XNuMHay77hC+JEUma+nlXxDK7+8JA79xyD09n7mp0eMETr7PDJfFlq/gKIa0C8CtILo/J5qAJcNrlJkgo8rKnFHSOiKo8pQ54wo6sNA/v05X7ZfQOaJobZCTjDOWGXhaD2kCfGqAVnUZVa7136/ffETcljLjRVBLC13cBQundhKBKSzEOaYO+Jf+8Obm/l3sQ5HVoi92kv6v8BRaJ9Nj+TxyGSx6LPcHYvcT3ixQrgkSVmAiVpIbO3CsKhTqDv2xbzl29Spx3HJq2RyssuMV8cfbt1kTuexGY9yPLKy/XVXWl52SQ/+bWk5cIAH9qsmyJzqrq/hzNM6OYV5wBJ+8dMGDMPAsW+96DR/oddpeii25eDZDmbcYWcwOSBxn4CaCCKxdtmyVAYm5m6XkXKtxTmO1ihdR8b7MNsXMH3gpajx/MjVPN72cpgO5CH7HfTY1bq3hsLdZzRKNhHfzbs97xUZdc9jgZUrANymFkfcU0/oWC/0DsmCszzmT+CEQiIsdsGSiJiAli+/UIU+ghPuwdtNGpuH7LRx0ll8irTVboiM48XDfC324+vgCAq2R9MGSZBnNlUEmpUXGgbd2OLa/hfm1t/D8+lBsX+GM3k2OX9ErZdza/pHZ2co9gTda9LR+OoRy3+nwZagVaTuSeroDDKV0v96QNg0JK/bcaAdeuxNA+YLrelmM6ACBzrSphvpY4AR4S6ylThV8GRRV9U0vKactQwF8lFhUniDzr/pdAlRYZC+9ZFZ1ADUQzui28kcVUXSGymeskzp14V/n22O+n69LFJ+GGttVGh5duCIPCS5XyhgXIvTv6WTGQsNNKrO4n7l7N9tn9D8mdlQLvWBFXA7VJdnG99KMZtDzsqv/efZUmEDgPObi6qg8u+Zki4WsgQ2b05Bpw1LVSMauUD/yQZ0ntxMBUVC
 5h//0qto
 zkUbpa4se6z/VTuDjRMRPtJcBM0IvMoFxWcJXlkrfUZDDCuJuNw5+MxOEG7wkoiAJjzmG6XUcKKT4k9r6oh3giu7GCorIYm32xnCTuFegn1WL0YmyOiCPlmKp4QSoiJQzou99rSpU9AHeowcJiJOU0lsKfPNLWV33cMrjDpvG9Rg7eRTG0YfZate+6gRnyCKfKvAHzjPwR3m0l0MrZzbGHMrynF5kBgz8ID7+FxTQ2Q16Y5PvGGG7MD3UkReGQCeyDebb7Np7J6/ogA6Euk4VBv8KHbW1z9c2XkEuWZKSXkQ0ztpkZgFdUvsqaI4oLFJ89FZZaHYEZsvE4qvH7d+LOMxP5aX5PBZs/wKwvmBbJ2eqtdxPR7PPwFCHj/AcjCC8gFMxSInEuMYUHWbCrSUjkVYiPW4al+JqUr89D1jW3UtCfEhI4mYMcU342gIAruSPxwmh9jWg1sSI6K9n412PYG1d1iHXtKMLgluDZK7wcf9RAxYBuqer9BYpVCAizztAtPU6QU3sjpjiSBB1GOz37j+iPw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pre-slab KASAN shadow population path allocates one base page for
every intermediate page table. This does not follow the generic
page-table contract for architectures whose tables occupy a
higher-order allocation.

Allocate PMD, PUD and P4D tables using their respective orders and
initialize new P4D tables like the lower levels. Architectures with
order-zero tables retain the existing behavior.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/kasan/init.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/kasan/init.c b/mm/kasan/init.c
index 66a883887987..20eb8797455b 100644
--- a/mm/kasan/init.c
+++ b/mm/kasan/init.c
@@ -168,7 +168,8 @@ static int __ref zero_pud_populate(p4d_t *p4d, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PMD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pmd_init(p);
 				pud_populate(&init_mm, pud, p);
 			}
@@ -210,7 +211,8 @@ static int __ref zero_p4d_populate(pgd_t *pgd, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PUD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pud_init(p);
 				p4d_populate_kernel(addr, p4d, p);
 			}
@@ -271,8 +273,11 @@ int __ref kasan_populate_early_shadow(const void *shadow_start,
 				if (!p4d_alloc(&init_mm, pgd, addr))
 					return -ENOMEM;
 			} else {
-				pgd_populate_kernel(addr, pgd,
-					early_alloc(PAGE_SIZE, NUMA_NO_NODE));
+				p4d_t *p4d = early_alloc(PAGE_SIZE << P4D_TABLE_ORDER,
+							 NUMA_NO_NODE);
+
+				p4d_init(p4d);
+				pgd_populate_kernel(addr, pgd, p4d);
 			}
 		}
 		zero_p4d_populate(pgd, addr, next);
-- 
2.54.0


