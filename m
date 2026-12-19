Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FC7D606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSdEkeJO
Received: by kanga.kvack.org (Postfix)
	id B991E6B05B6; Sat, 19 Dec 2026 05:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4A416B05B7; Sat, 19 Dec 2026 05:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A38406B05B9; Sat, 19 Dec 2026 05:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 731576B05B6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:14:20 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A59381A0C7D
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:14:19 +0000 (UTC)
X-FDA: 85560322638.30.C50CC83
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf28.hostedemail.com (Postfix) with ESMTP id CC296C0002
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:14:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HSdEkeJO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797675257;
	b=V4j28jL8WDYs/0T7PJT4ueeb4qcAIiaoT462/kKfSSkxKTBwGS/CBqU9k8AfsUzt7mgKAO
	iqxMoFt6E93y8Sk5C7416AOg7lY6g+yoTQjaH+XPkh/7K7flK911ofa+0v7WkPbnFpGdeP
	7hU42cdO4ZeD1JSuUahfY/+aAyP2xbA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797675257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
	b=19uFHtg2HRrjw+V0GJGVJe60adDc3TpvOG1DTliIxfFJV80Qzohxl4+vbBBZvPlefOCZge
	arEjGwOhTwc5mXVee9Yjs4ucz5cucUYtqzaMwg6RR5VJth3zcZjY+6EY84Q5hXjqUfuhQE
	vyNcJCZM57UKIlP6+T7+4UdEZ9Hau3M=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HSdEkeJO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so10178535ad.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675257; x=1798280057; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=HSdEkeJOZJfNv3U+mb/lTvo26Mtohce+UkjOKZfzMvS5nJci+LZw0uPzgriQUkVilk
         MHZci7Fpe4CN+3JcsrjdqDKDbol4F78apQr7RhuTmklqsG0cZVrFle/YVCIFLS0wl7n9
         x1z9TMbFTr+DcLhIZFeMK4ALcIVVVlKXc9Y8YhnCVabjtcgPMuxLsE+dwS+R4XRNyI5P
         gutIwbqaw/4fcz6vN/DiGXw7CaZy/qHVUfO3noRP/p3b9htSU/zPbfbGWtmTeq4oatB/
         cIlr6itKFygfCoxXJ4X4V4vegeFbC5GLB7yc0DU+OkBNO7znjMMuuyxhgyzUAZIiffM8
         rDqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675257; x=1798280057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=t9Eee1srTtHw6rk4bWhvO49IvQ/WqlqFiRMcMog6dtWJ9vslZIwO75DW5Kd2K9UBKf
         BMFaiq4G9Ndm54om/yz1nNLZQTwKoyrJhAAU/E62k+CYaQR9rwutyZt3sg5GP1kfGoUJ
         lrxtPbYm3vnBUWwiyZp+UJOoOlZuLudzSSnk5LNm30Tfa++Y0S3FPRighbavi5JaaNqT
         kXFx8jYAHYn3JrlfMgNu8ZqeBw/Z+OMiB9PP5y0EF8e7zGfqf0dEWOFWz7anT20+OeOq
         lfVynFlZGv0ViDMPBdvCYWeEAbuZDBsaK01Zocjve67zQcnezvomUMXihKXY7TrkDx5w
         y8LA==
X-Forwarded-Encrypted: i=1; AL+hErF7Rrok754z76oBHsTrV6sp5fBfFes70j9QYUbFrb9QYGnE3vUaqyrJG5xbXIbAvERN2doLPHncBw==@kvack.org
X-Gm-Message-State: AB4q+uFA3yX0SMWf1q97jIkJ1wUJdbjlVQ74fsOQ0YNRWwg8Fs0IZVQV
	5lFK78uQtkCZdo9VYHc0dbotqJnCqusUy1XzApu9VRQ42O5ogiNDAyj5
X-Gm-Gg: AZFdTZcq95N1DJ4HDeGXiCytSVCszHnUcN2507IAzTtb98HijVzv5HvjulmG3DGk4zH
	awrOKHbGGYfd2Xay6NkKVA8wfEDYWSQsQO6BF1Tx7BCfL3H817GXRK1NtOWvQNltXQiT+Jd18bE
	aDS7GVnwQnbG5Pg9C3eduhYqFIc19bkucIKFW/nSUAcGugqHHzd9Ns9+hsAEosOSsVZPH2/Q1Ea
	IAfW+5ESX9AJ5dcw4XIOyTTmePQ7z5qWLIJh6ZiBY1xcFHD5qnYiCDktL+UVFXQkAxzaAFgGQ29
	JrauIWA3kwrDMYzjzHhQ+BOtSFpd0YD3pd6MfcaRDnMKPWdLUJlAVxbuaXEUuMCw/PoV5gOF8Bi
	K1K6i6NwkQVWQx1Vt0jbtK3D1gwYbM7Gstx2I2FCrYQOWC+BAb82+13hZ54foLXaOq6PhCiYAWw
	N9xmmdMmlUv7aV64JoKVAkjXtywNTtsCW2biBHdYpUpgc+Sxxs2gFnmMRnB8XyYsXG5Q3PYydy/
	9w23znPPj+MB1XOQ6mhoeeAtKDZL1AIa/pz+nxYBAEPDSzfzoiZymVRL9ophqaODX/rShjSyKaD
	z2p1L9Gfx7FYYyvHnAdB+CAMDKKwjjoqdx3JOuoeLcig7tMXvYYIdD4tXl9x405pG0t5vLpNc3y
	fVd17Tjszhp/xFwhQlaLEPGLNuifon2L9NiQJiKuVIpnXzERXMRsIY7ZjlsvqTEZC4B0T5ZauCZ
	XzNtalgtnInj99bZrB9QkGiQs9ol+mdQ==
X-Received: by 2002:a17:902:e5c2:b0:2f5:3332:7bcb with SMTP id d9443c01a7336-2f58cfdadb9mr10819045ad.25.1797675256487;
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm973849b3a.42.2026.12.19.02.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 21:10:02 +1100
Subject: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4V07ShT5OXK/zAs2jJADQXTAtEQ/
 t0W40qXd+bck7syR1aTY5doZZYW7fQ4+MAPEVOdGFoCXfvMeMwz5BiDMWDa3s6gehLWf3sCjud
 GFijKNK+Zbz4sNfq5W2/VJ7tZ3klNQRUIKRyBtGJQXTgZc/qRBiSgnXbTaF/7wgWD8jsG/45ZE
 BDKJC14WieizPJra4Tuj2o0rNq27Q0JIE5/8wAAAA==
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, 
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: mcp9iyxyebein8t7dangtaj5giebpp3c
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CC296C0002
X-HE-Tag: 1797675257-715762
X-HE-Meta: U2FsdGVkX1+HfGfYW0bYw59j3sQKVpVk3wY/0aKVYDlq8IKTItzSfOkgNpm7eOHXSkcONl04m4T3x7/j4OCBO6ky4nGhqQYGtH6g03HNXQmXCdXCpzfDFsZxwsUvmEdArMJgPr7S4uf/KFHTQZb2vAZxfuGewT3Mpjqa6oUJ8OyZC5KxKku//pYeCAd+B7DR7k+2TPav0g8CHZ/O6kNYy5wkwH3sqcIlHVzWeR8Gqc0caV2Qxo9hIOEHVVG1dWR6oqH5w4vmYFP3dbh/McdfVxco7k1Yzq3GnWd8GR3eol+ozfQblC/hIsRNBWbluGx0iyj6lJSlnRWEZGwlBSrvwYMOY6IebYtS9Ps3vg7YrGsn/K+JDF4pIYp9+U3Zo9wgi7jRFxBxEEb/06bmTKZznBpwekd2Pu1Mo98he0xalzpaCgBtZlnNLABOLCz2tp3L01RB5ZWttxH574CYARBD64Sp3y4MjnVkPSZhYEK8N/Xmcun/B1rcaLpLLuedGz775TIO7VUBMwdVKMsE5uxKplcgoIBJf7Zt+JOBLgHq3j87pRHHEv0A83QvuGKbtcTP3of7u3gXsnMdUTKWAlCFBuXEAyxOsks5miEfTHYr5lc34PtGqLdJig6BOFN44Yj3tKr437G0PirLlZ6rVFJ7zzb6KOBy6JTHYpZkYyzyrPhilGoeBBw4YgwSNrTYvmfwePhFyl/bmULAgmr7yYRD4pjxH/41QwJ/Em5AviDx8OZPRUy5WJsIGAS6++Bft7Mz7BiIM1Q8Q7hSPlMdPbkNfWTJY16PQPCo82+n9a9CeZg5sjvsBKWz4RPoUIHbAUaSC5gcDXMogJrogNrqFfiJe6nyFpOV+ahOkpA0glVvS9xfKUvQG68MGuFrRj9l3YqMi10hpv4y5NwBOUD25jbcHAIiRmQAis5TvifAx5Rv7/tnsUENtHc2FcLpfpySscGD9C+hgzU509glsZ8zBxq
 3FgHyudz
 6VYyNjHYTyjce91UwpIJ7+FGIQ3aFWMVm5J9lLwJ0iCDUOJvxD9xv4f1/ZKfOv1TCRWq+wVxevCFNv7V8XafkrNpwzM8zUbTmtaAcDQj5vI2UzkbMfRwtWh7eXRB/vAybvMiaAgiC96j7wd8NxVo4UQ0T694eC164DpT62NTXNlmCm2J3vCE4Q5mrQ7x0So7EhzTYaHxhf3E8QnQ5gy0uXMFIvQO1UiKiCsXubLPJ/z/XPXjCVkmcjb3I3BoZeJptjGT+ReY1+xmZiyePPhR/QLfa/rxpTk/VsWqohMzrITf50p5LeyrbCCWbW1NXrOMYyeRHgAjdGEDcPQ9gFdau9Vcrc+4fAxL0kE8FcRmE32ImAw4tT4+g2fOdkY8UeQ8yus901ntpEcvTGQ2t/mIkkK+JCkqDnGvHmceBfi+Dk8vmSuKQoSlKjL7PN0N5OYonPZPqGwMF8HaQIUGKimQgsTNx6Oz9Qo6gP9Q+ox9CG7R4opBuhDZggzWTqcwCY9/8slnq3AYvCzSpzGn4AtQUHIMQ1nmjUTdQ8aiZZpUj3OOXgqqGlhWhkkH4/2tA4NIx/eboNpFs9q6D1vo8DiGkPVH3jWEhUZ+vQeyje3V/GgSiJOcAH7BJcotq8DMY0XCR75pYl46uiMPLGZYazqVXtWeHij5nIl/tTZZQrYiILSmqFQhxUJdI6EctMCEeRAi+1KuW/r33vJ1Cb457pXFEAj6bQXsspOyHA2P5Kcm+N1EgZ5OchA5X4q2EMYS95bTTZ/YApXQHjdxGZPdXm0+aDXmwog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

The page table walker and look-around also clear the young bit in PTEs
without clearing the idle flag. Clear it in folio_inc_lru_refs() and
folio_inc_lru_refs_walk() to cover them all, and in
folio_mark_accessed() for unevictable folios, which skip the refs update.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Suggested-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Based on mm-stable, which has MGLRU-FG now.

Tests passed in x86_64 and i386 QEMU.

Changes in v2:
- Use folio_inc_lru_refs*() instead to also cover the page table
  walker and look-around, as suggested by Kairui and Lian.
- Update the subject and description to match.

v1:
https://lore.kernel.org/linux-mm/20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com/
---
 mm/folio.c  |  2 ++
 mm/vmscan.c | 13 +++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..38f66f67b2ed 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,6 +396,8 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
+		else if (folio_test_idle(folio))
+			folio_clear_idle(folio);
 		return;
 	}
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..b7542c7591aa 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -856,6 +856,17 @@ enum folio_references {
  * LRU_REFS_WORKINGSET independently to make full use of tiering.
  */
 
+static inline void lru_clear_idle_flags(struct folio *folio, unsigned long *flags)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
+	*flags &= ~BIT(PG_idle);
+#else
+	/* On 32-bit, the idle bit is stored in page_ext. */
+	if (folio_test_idle(folio))
+		folio_clear_idle(folio);
+#endif
+}
+
 /**
  * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
  * @folio: The folio being accessed.
@@ -929,6 +940,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 		lru_set_refs_flags(&new_flags, refs);
 		if (gen != old_gen)
 			lru_set_gen_flags(&new_flags, gen);
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
@@ -1071,6 +1083,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 			*new_refs = min(refs, LRU_REFS_MAX);
 			lru_set_refs_flags(&new_flags, *new_refs);
 		}
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

---
base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>


