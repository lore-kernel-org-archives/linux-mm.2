Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85F96606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9WEFVM9
Received: by kanga.kvack.org (Postfix)
	id 68F6F6B080F; Thu, 10 Dec 2026 12:17:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6667E6B08DD; Thu, 10 Dec 2026 12:17:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A5486B08DF; Thu, 10 Dec 2026 12:17:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E478B6B080F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:17:26 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 618CA4078E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:17:26 +0000 (UTC)
X-FDA: 85528729692.17.C7ED605
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf28.hostedemail.com (Postfix) with ESMTP id 8650CC000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:17:24 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i9WEFVM9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796923044;
	b=QUCAVw1qWbtJCkz2WkBb/matEncpEbndLCoDMMhGvncYGq1fvFv7QGW8mN6iJ1v98mGT7P
	lb4+TPlkFem6AmBZv1x9WI17wh/F0OzoVKN/yOEhf/Xre0QZVuAu/utZhLaianeuS6xoEh
	KcjfSDl0j0NarFQ1sA6ckhDK9S0uY4I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796923044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
	b=erYnfVQwyRfqXvt0ZYqBcQN7Ruv47UhmUMu93VZpal2R5P4pMcaQyeziTofZ7xC90OK1Pe
	vqNgtmL0qxRlcF+YS2R29h9DTRXr2LoLpK2ov4aXNP4mzCeXeQFFaRz1Z+mihe2yIAD2nS
	ixS2CmtJwUbKf2dcZa69OUitKhFXNqk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i9WEFVM9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso9585145ad.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923043; x=1797527843; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
        b=i9WEFVM9sTN3cQEPabu2P+oQRlS2fPJlR9/jJm3TiJIDjlr1LOE/kkipem39mngR37
         r9ar335lIbXu6XgLcVodViqEeCrlSAAQ57EtqCRxP9qWFRcAXyrfEebGcssV1kQiX2pp
         lXMdZaadE7vdluKa18Ohli7Lop7mV0332zZW5ZqvRqNZm/AmfreMJdoWSHucJphTuKbM
         2wD1uMXvsAvn6vCCA6nC6vlojJHhDLJKnO5hhxu/hLyriWlz3rcavj1Fuf86vNFmECnA
         wGKqmEnZ/3Vhg7GhTzbb8lwKfPcc1YbfiWCtGqFKCzHhUNQ0j9WRJBsBleddtzjDX5xR
         6SqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923043; x=1797527843;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
        b=D4sWX7Y9GBgZ1yvw1WflKfmsw31cm6K6FBWXvtGbaGKH+YtS36ewbe6vyAbOVzixEP
         /xP6ftA4wFJxz0VHSvowwpH8gCBiTmnhn2EUAMc1uWeax4+6PfI5BP+KJUufOHDcWSeh
         son5WaVs1SP2DToXyGzJDisn5LB/ueUM3YYYHpjky/U0fOoyasUnLhWAXc0S7A/j488m
         66uegqodr7l+7r7gQOQtwrsvfvwvbOazp5dyrWyyu4ABnjHVoFo38SsPKWlbPkV+EHrD
         YdmXmKkGDEF1ImMR3XFAtZu1Nr4ZtBYCcvE/+vOkcvk+VovWATIc/TP8hg8vrV95SN00
         yEUQ==
X-Forwarded-Encrypted: i=1; AL+hErFJYnEBoYa0MeboIUJ+PpyXavrhIuKMNCW3vvOu+x1WLx+PGJQcoF6xffrQoVnlMD33c/BxXz1SYA==@kvack.org
X-Gm-Message-State: AB4q+uECbyAGvVprdOJi2QMp+vzNYmweeTAvThZeN/40ZzS17q2Cn6YA
	gasoUJ3cmTaGPiu+qhyTD9R+lskoEltovhXozSOBThFeV0pvwzHH/gey
X-Gm-Gg: AZFdTZfG5JayIKRMz70efxnrccak47M80xgtD6Gmgfz8c4irdMsDjvSQkaBCBRFn+qm
	geJ9Lm5OFmG93qVlRUeOm3sAX8t4KVeUtaOwgyn/YIKmQYbnc2JAjxnnwZxvSAxBXlKP6T4yOXa
	mIVqKw4yOCDb8h0VATNJKJOkW8wjgOAMseE+senJQB2wKQ8LcrWImH2uD152m5cbSV1l2fJ/VVI
	WICU1erXIiisKV1hn0BpYz9rKzLhefmwbViZ4/KndQ4CHxzlYndpE9FCkhK1QR3e6nxD2VoWFYK
	vBFwf9z5J53Gt0Wq/GxxOWK+1b5H5/WlzJrkooHZYmYwLN/1P4uOHruX0k0tKiF6BoXgTbl6dyK
	HnL7l7tfrFcIvekOCtEcGZ8MswC5MPO9MZ4xNL8zrG36v/poCBVMs9SyxWy9MrJlnLk8rOSHjNB
	v/efNPYOlpHtghWYXgnzIjBUpgNK/elAIUSvHfv3x193DKUrK7IJMgAJj3n2jgAjqEHKyEXSzW8
	Ya2BodICVEvxZi2koLzItW/+Pu8irj6N2he+PKEUoETo+NQfo/ZR/YDJVC4WolRN5zIIBM9Kx/u
	Sg9koC8pdizWhRFXFcABf7fZyCkayOw/P8965M+h5eetfr5Cpnm6Y6Ioq63TD8p/X1F9C63m1js
	XHiRCNOpGKlgaI/Vi6NARThHctkpxoa19KLlwQlVZjvHi5wUaSr6ZMomdgq3VhTy4D11smoSS
X-Received: by 2002:a17:902:c950:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f47bb161a8mr432145ad.61.1796923043104;
        Thu, 10 Dec 2026 09:17:23 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm43461625ad.60.2026.12.10.09.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:17:22 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 04:10:25 +1100
Subject: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSw7CMAxEr1J5jUUT8b8KYuGkbhvUBGQ3CKnq3
 UmA5RvPPC+gLIEVLs0Cwq+g4ZEKmE0DfqQ0MIauMNjWHow1LcaIcZgko5+YpFwnRmt2vTsZOu+
 PHZTlU7gP76/1evuxZndnP1dVbThSRieU/FijGLc56Uyuyv6fYF0/9fqESZ4AAAA=
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 David Hildenbrand <david@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Kairui Song <kasong@tencent.com>, Wei Xu <weixugc@google.com>, 
 damon@lists.linux.dev, Suleiman Souhlal <suleiman@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Yu Zhao <yuzhao@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
 linux-mm@kvack.org, "Liam R. Howlett" <liam@infradead.org>, 
 SJ Park <sj@kernel.org>, Brian Geffon <bgeffon@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Steven Barrett <steven@liquorix.net>, Vlastimil Babka <vbabka@kernel.org>, 
 Barry Song <baohua@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 8650CC000D
X-Stat-Signature: 1c4pgwwif63e51uo6uo83obct9s9zyq5
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796923044-995582
X-HE-Meta: U2FsdGVkX1+T9b7kOM5kltdloTLnkq4YbTRaN7/mztpEwksEtPjVEV1ngF0uKZkC8VIUGX8rSDB5N1DwaAdyq4DLKPypQF9QLt9zk0V4A4dz6TPLaFRgbeWVYALe4pyzcxG9sU//L+poM8U77jKEVinnfXYUaYw/YWpFGHfVbJnEujwDA2LZ8I+w5xVBYGIZVH/bxbYn7KIO744L8NW6RPQJm/ZADO3FMGIXfUrovhu0Kh+laRHLXtoPmVzDWOMs3GJS9idlisjgbDHWxBk9tTbFREsJeL0OuH+ave66MoY+Hga8HIw0xzitHXb8KPd70y3ynVpGH5ULkRfun0iwUzD4NtlG5Z90DuU/hOnW7BLTjumMbWnT9WUNvDWNz33tu4UHAuyKzT4wP0zpYaUxLCGQx2J+c9/0CGrr24fa8jGwFaP8YTVyNtF6ZPNcgl5r67MVNaDkiWFG3gwF7gEN9WPyYfaaaCTyEBhyvzlnNasphChLCM16uHDK/uROANsEtfHhp7A83gXh0JtZogexuK0nQPYKMUFnDe5RntgiqrzyH3lX82xsdOU8ILtCkPS+0hGBRb/3Ig+EEro36gGh6dev7ZDB4LocsNPqt58YdErAGvTlfT8o4gV1xUGwk25mgDmJ8ymKxxIbmas0vW4VP0tWIMMV6ROIl/a0yq6EM+DxhcM8G9hW8IywyGzfklNi2wScidGeZj7WTeGM2XJU6xHD2d53N3CeH2+giESOOGLsKVbLZ4KEeESoX1/dK9khhKJFp0EHuhrfSgAuS1jB5S4EpJu/R+r7O7Ln7h96ihKd4cGlsEQstvLbIzUgH7/c3xYdtvpG49mUJUtimtUt8MrUQDU7oAN8JRDX6VyyHcE7Jf6nwG7LxTIIOLjFxgY0nEo4Mg8c4gdMLiBNAbJ1ZwotYLfCupGLz1vv7bEEo2+0Mjnr7dpv78xoCMxCmC4zwW2aOShXkqxJXMRfHNW
 HSM4nWLR
 NehAaIKcDlFXxM0Cu+ExQ3q/1UPAq9/4d1zJRgq31gynCWYUV/OxbdJ0uT9GOw7u1CKSqstpKOCJoH1mLjngOKjvc6ndlT5jkd2d5LKtNv0eoGNqhgQeSCWmKqFPYn019q/uPkx0/eSguuf+93jmbeTVTPhMmB6iMgtfI0Os8YEyD8Ibct9B64HYgOS/cma1tkB/joCO+Gvm//4xN8hgscjvoG6Kp9svUF5p3jwdK9xJ1Q5dlgvS9m/baK6W17rosnufi48qL4i5zbFlBOpKzQY8WJqkzATAXJ2sLc4Ox7Z8tJsr8Aeoy5nquHgVAjyW2xQ1sAeX4Es9ueRgoG31BvATXPjeBPj82+b2jGQGt+vyDNA140EBlGKKgvuWgmES6YKnCN/gQLbQNqfubAUbovu9nPBJx4z9WrZaBuZAh1580b5e4M4CL6zfVJaT1Psym0WqljQhTXaTNZnb7yt+jLRg/qxSa7LzfS9YGUIho5LcJwGLxfJNWMZpnVy1UnuJX6Xu9mnwoiFm4YXuLwF+TuUGhhHH5XFlKvYJlAKTrCmIklJBOX3WPp3H6zmh7zBoXVFwkIrXvZ/yOuOyZoXfBTZoWrkaA9xV+xuKWn9hZwGWdfrn0fu4JURkiL6JvkcXqKmdx1MsnBVG8W7w=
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

Fall through to the existing idle clear for MGLRU as well.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/folio.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..3b6ca2b20d1c 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,10 +396,7 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
-		return;
-	}
-
-	if (!folio_test_referenced(folio)) {
+	} else if (!folio_test_referenced(folio)) {
 		folio_inc_lru_refs_fast(folio);
 	} else if (folio_test_unevictable(folio)) {
 		/*

---
base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>


