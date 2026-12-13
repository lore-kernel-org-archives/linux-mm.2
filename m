Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF362606A32C
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 16:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydFdAc8r
Received: by kanga.kvack.org (Postfix)
	id ACE916B00EF; Sun, 13 Dec 2026 11:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7E6D6B05B1; Sun, 13 Dec 2026 11:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96DD26B05B2; Sun, 13 Dec 2026 11:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1D0A06B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:57:06 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8785912012F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:57:05 +0000 (UTC)
X-FDA: 85539564810.21.EC20B98
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf22.hostedemail.com (Postfix) with ESMTP id CC378C000B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:57:03 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ydFdAc8r;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=gserdar734@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797181023;
	b=ZDVgmAfwcexKv6WeVrtHbhFdrJxR1rWs42ZOnL5mr96zAFYSd5abWAViXaaWXALFoVqFEH
	gghiM0fQaty/BR5f8MPpCpTCvVund2uV+1Iz2CD3/pMHy236quIIV2GF+1eBdZdE1wma3P
	/KK7TLTgVZiJPePFkqz9iQMW6vybyfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797181023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=8Kr4he8pceFpzS0bZn8DbMhPOUDxEjCsj3ygLr9RQmc=;
	b=DdmjBSKC/PqFy+zJfKR73CVaIUntIxe/9BDF04Rb4CWAvJ3byM5QNzWakv8qis2JRaS+oH
	7m+LTlDYwUsUk3ZHZ9Po4Il7DDTBOk0XcgEggxFXue33hDoMFfErKbGnvweDCAM7tUK9eV
	C01Xadw/xX4Xafz+W4yrm2RVE1sMpZQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ydFdAc8r;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=gserdar734@gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491971ac844so1974984f8f.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181022; x=1797785822; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Kr4he8pceFpzS0bZn8DbMhPOUDxEjCsj3ygLr9RQmc=;
        b=ydFdAc8rNxW4hpRvMqfPNzYCCJtgLb+Jbx5/BLoZ0PNp0utRQmznaGYLv38pStQr7m
         6WNE4fszTSacxtmtt4T8KqyOkOrM0oH9790+j91vi/HiEx7DPdrbm2zEbU8EoISl3j3S
         cahPJxmfsKpYY5sPVt9BoTpVIjj7LiXUnN8bvNrLsTVJYzTK5Z02PoiMGKOklZbDDB3u
         iwl1LDOxrWmjGDsu0/X6mYsr4y8+acOKNS9LbMZ3y2O0jJ0HFvJSoYXmRG1v6GErQcuy
         T4FKjuQwZhBodtlNfdpDUNyIgTG3v+sx8znxeQmpH0vi2m2m5fT42R6pj4HNy6PiFb6z
         Hd8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181022; x=1797785822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Kr4he8pceFpzS0bZn8DbMhPOUDxEjCsj3ygLr9RQmc=;
        b=zNkn1UtLe2Iy7gznS7YgOqeEHgXl/a6P3xL22FixZmqOkWIy+hIFiqn83evB/Iwtc0
         JN9Cboar2mpXfTC0jQ9ipEaURVdpFZdJSI5lf6ruTndkwU+6KrbsNQI0NXXfuMBJvZZ/
         wzbeOs+Om6oe8IDjO8Z3XFcpZXY18eesBbjI2F+2efThLrlO40afXHzGfyKbJzpvIR0E
         Sgu1uhI3NUmKmQAWu+4FOfSATsmHIhbsBwee7Wh6PbuWwR/5ld3A+zhPZzhjZ/aIS7ds
         3qvRXr9r54snihBdphaGxWxeAELTwV2Wdx+oBN6YdstKO88w714j/M2cpZeYuBRVkQtX
         xW+A==
X-Forwarded-Encrypted: i=1; AL+hErFBkkXmhAB9lG4tXeqo5bHHZ/16NaI9tjX8m/7pJyQ+c9dC4RvFG9hhXtx0xo3/7JF0eWjpAvWdpg==@kvack.org
X-Gm-Message-State: AB4q+uEAXHgatrOk+R1/A7EbKjiSy+VE1hmvV8NeESLUl03+nj0a+Hd8
	sOKF0fhGjzOY4aTvhd/KWsxQwMz85NlAofB3UczzpHTGUu3BLTiTRYHh
X-Gm-Gg: AZFdTZf28DcwgTK0CxtFuZ0UK3HuO3CQ8fUxzB9zuiJfdqa8erAjRPpFDX4OV6NFcuR
	llVpnojEjfSracE90Iul5brophnaT7sNXqKwxXPZsiT2Ryoscu8d4SsWMI0z4FF5hM3/FLHOXZy
	c02TcVcFgFSMNKT5/TJeRUooPxeYMMCqlkd/7yzWNDoRI24Y7fra1l97iDUe12C3okK+ZhYByB8
	vADEJunjs6StYe8jC9NIV5TzqKgMk2TDwgqwC6/OesVzQ/uGr9ZrxwsHdFlXGBN/llCfF9V8Mer
	7B/iLLANlHK69uqdK5s4Zx4CULP6kIXAH/lEbGrjCNjWCVmvUsOsl8zRNteUP9Qfz46wQQKAelH
	d2bLZMYC/hRYzf0MkdxaZxK6BU6qZNAgaGLjsDs8x6Ir+eAmAk0d9/CKRfxp3NqBoWKv4xU1sKV
	STggEPEA5DJOm2l42/MpWz1bDfxJI+EW+P99vYerd8B6flQXYP84G3z2PbHRjpqw4ViC788zFHz
	lZ1rmm/8pbO9zWwsGfETpsdiZnd07JcZHmfMlL5kn/rdcgdcrS7GImv6iP8nGlwuFTUhbJRWT8J
	PIixhT7QslVhA2YT2ri/cI+ZTcUbdCsGsHSEBY0QmQDTtf7azu/n8Zk=
X-Received: by 2002:a5d:5f95:0:b0:4a6:5c43:6a44 with SMTP id ffacd0b85a97d-4e55a7d9485mr7077286f8f.34.1797181022193;
        Sun, 13 Dec 2026 08:57:02 -0800 (PST)
Received: from cachyos-x8664 ([2a02:e0:e207:4b00:f195:ca02:644d:a7a1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ccf2sm4573830f8f.41.2026.12.13.08.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:57:01 -0800 (PST)
From: Offihito <gserdar734@gmail.com>
To: akpm@linux-foundation.org
Cc: Offihito <gserdar734@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org
Subject: [RFC PATCH] mm: skip a zero refcount add when mapping an anonymous folio
Date: Sun, 13 Dec 2026 19:56:32 +0300
Message-ID: <20261213165643.771197-1-gserdar734@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: swicjm9b1ajm1qzxefohenb4ynsetpaw
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CC378C000B
X-HE-Tag: 1797181023-823225
X-HE-Meta: U2FsdGVkX18f9dZXTUNo1Qbixe4DSI15ppduG/mwj05Q8zsqen+S6tYkYNuShCg9kQcTWgJ4SkSGed4jHv+hHsyZfdupEd8Nn6X79l7B3uClFGY927DckdNZX7BeOSkXzeHneM22R2uTRfHHIXbMjmKYF6xX2RwWUXeKEViMYm1bDos2ugqBu7OR1gEGEOHQUmMBYoXEjtFkpWhNszBD6G1zsOtFYaL5hs3rP2QiRTGGRsauj4/Y6aopq+2WswxjqdshoO4digckHW52k+4+11T++LpJN2IGtR2RmMvM0JpDXOOqNUc11BojuaPsTzZExsDFMlyN3MpMIf8AiBtprMhgldaMWTHK/1l/tRya2ZvFlPM/zY7AukngKks79v2seg6NDt6hl0v8nTCOrnYFyTdbw4Lf1f2Jkeu2uJBXdm35Nx2ck//rEzcLn3T5tNgwp2TR+/1HIfTSQAWgSvNMGXmoskH2idNpiqipSMMsvp1M3lHWLoS73SkEI9ez8qihYEdJu8E8P9uR+do0QTp/TGR59KhBug84KpaBJ7XpsekScd+heAq6rQEB8tyWRFgzlLyEJoGMW1ohe3DzMGgNO2TSZCSpg0DTSbETkyp1EQTRTnx/V4M3Kd7kvbkHnosFbyfncVlM054FeqOsRgzK+U+wkg/LbTvYfHHtF//iJAA5vYilpXGQrNpM22Ba7gP4+SP3yJ58accyZtoIAU+Ly49l6rikcu9q/h2UkFghlqSB8m2x6kZWtxDcNEJO6vnvri0/gPXzVe3hm3k4zdBYw0JGuf/OmAMsa6bpU8O1PECiR1VHGsl6HzH6ytoxdB0YdB7E7vve5LVDKcYzR8h0fR574gVn13DccBdj0dsvbIVcbqIWDV2G18zFLEQo1kPbbxiWt8WSw/CohW+Pt+EtTcG6hAr2a/M/jZ36KJwu3qNOGO8ZgypwrOSee+JB4tYHrQKq0aTKxfhdIqAk6wO
 qRuxjjuu
 U++vRyuD6CFhYuG4pWJuGc6mZv/gypV4/9t+W3F7nLh8xANpsiTMmBXAzoTjAwsT4TjakmGgpUDiuIwdiaTR2BYnHtKDnOeD8Dw0/5H4wtIzZLKEA+Vv8SmxViMpsl2XXc/RtdaxG7uP38ZcWcusJzO5eiNUYSSndFH+8cM/lbVZGI5Mot6LK8NIU+F6+Lmcu4s94tZgs7o7UZDHJq318taPI5KLkIgYJkv4gYeZb3bPH6m2IFA+Vi+161Cyy1mr7MROVqJZTsgofQ9vPKus4sj1vTESPYpS8WsiP8qnB8sc/0GkUQq1OQUDNuXo4ut+q426HmCQ+h8qbx80FDQfsOtKijUZiKp6xLnY0YbMPv9WwBYhBlFmuFSXPAq0V7gDUEbMBTLtRErvkANU6ba+bHF150Zpb1nniZp3EVODPNsYpqj//Mfidh7fQyl4KJRfEpKuUXxrFhrhOdXNKWAD+HfyDPPW5Yqdshq+V89WU8XsTcnwjWa29wLKCtjz3nm4+1yaXarXq5VPPClqkfbcV3TKVuiAkCK+0dKQiY8ikYL+xbOEDwc98MWAsyzqWB2tuamacLHsP48qCcoSSQ2ZBlGlkQZRGhA4A+RYqlOkE6YcX5OXJ7X9UlM/0V7iKs371JCb+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

map_anon_folio_pte_nopf() adds one reference for each additional page
mapped. A single-page folio already has the one reference it needs, but
folio_ref_add() still emits a locked add of zero on x86. Skip the add
when the folio has only one page.

I compared the change against the base commit below on a Ryzen 5 7600
using QEMU/KVM with 1 GiB RAM and two vCPUs pinned to separate cores.
Each boot ran page_fault1_threads -t 2 -s 8 from will-it-scale 75f66e4.
Both images used the same config and thp_anon=64K:never. The boot order
was baseline/patched/patched/baseline, repeated twice.

  Pair       Baseline      Patched      Change
    1       1,548,214    1,643,583       +6.2%
    2       1,617,041    1,626,419       +0.6%
    3       1,671,497    1,696,229       +1.5%
    4       1,706,835    1,717,385       +0.6%

Throughput is base-page touches per second. The median increased by
1.6%. Earlier VM runs without per-vCPU pinning were inconclusive.
These results cover the 4 KiB path in this guest. Bare metal and
large-folio comparisons are still pending.

Signed-off-by: Offihito <gserdar734@gmail.com>
---
 mm/memory.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2..e30698cc2 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5524,7 +5524,8 @@ void map_anon_folio_pte_nopf(struct folio *folio, pte_t *pte,
 	if (uffd_wp)
 		entry = pte_mkuffd(entry);
 
-	folio_ref_add(folio, nr_pages - 1);
+	if (nr_pages > 1)
+		folio_ref_add(folio, nr_pages - 1);
 	folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 	folio_add_lru_vma(folio, vma);
 	set_ptes(vma->vm_mm, addr, pte, entry, nr_pages);

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25

