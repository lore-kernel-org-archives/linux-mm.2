Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B39B606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hENegfHs
Received: by kanga.kvack.org (Postfix)
	id 2A17F6B05C7; Wed, 30 Dec 2026 14:45:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 251366B05C8; Wed, 30 Dec 2026 14:45:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CAE16B05C9; Wed, 30 Dec 2026 14:45:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DBD476B05C7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:19 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4B0B1A8B1D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:19 +0000 (UTC)
X-FDA: 85601678358.07.F699B2C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id A11CE14001B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:17 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hENegfHs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659917;
	b=0vxFhReXXyKrI69EF3nE06BnQG66xRavCYvpWh4FA44Uj4/u1QzouUJWKL1AurP3CFFZCQ
	IP1WDbvDf2nlgFLfEjPBKVEX2nq4cypb5YEITGgWvisMdsXvl9fBNNXnFfwSnfxEZCvpIB
	cCnWU9sJiw9kBG3bB+fzpQ2S9zK8wEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659917;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S+8/OLj6i9723/81ZCJbicofHoVz19Rsz3XjPFcMTKg=;
	b=s3Ggf772kVLqW0w+c8xNSzdWrOVfC6wEfyvqUwJigV/GIUjMPfQjATpcMe0s9s7/d481Es
	QeGwdlO2Q9G7Zjrj5ePGwkm2Q+lV60I38n7dh3WP2HYBJTRsNaIg8uhP1nNJFoj32Npbdd
	DbozC4v1swlw88bXTAxJDGGtEoa69Ug=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hENegfHs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 43B88618FF;
	Wed, 30 Dec 2026 19:45:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394121F000DA;
	Wed, 30 Dec 2026 19:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659917;
	bh=S+8/OLj6i9723/81ZCJbicofHoVz19Rsz3XjPFcMTKg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hENegfHsBu+9GiE+LlmEAma9GrYZR4XNTn7m0Qi8ooTf8GU0388T3ucxC1reb0wus
	 HGTWKi57NDArKXrkCmnAr3ieQvORhc3VhAdh1kFm6RqNb0ybn+GHIaWb7WPisSNMrP
	 uUcwuPplWPf0eDgiP1CiC3fpOUZ0SCtJrxx8P2s+lU6wmqRXzv+617VzMFtMzxMnJ+
	 gldVfcVV/4MZ90+ibFWLVndakqZp6/lbPETpIdZTc/P+QzuVYak2Vi/IOOBpDwqdgU
	 54zwPSXZAxJqvgZRmBqOIKSMtGCtLlMTeiLyJ5pKwzNV3uVofHrdM4Jafw66dsRJdF
	 JeDVk6xEaSvTQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:27 +0200
Subject: [PATCH 13/39] mm/filemap: don't export kiocb_invalidate_pages() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-13-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: y81njgazczfst8cyddkb9qhunc8qui8t
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A11CE14001B
X-Rspamd-Server: rspam07
X-HE-Tag: 1798659917-482703
X-HE-Meta: U2FsdGVkX1+jIQcg6494cfYP1BzmAqBQ9O+5u09q03sn44VB1u/TDjqeMDmn+q1+LfYRORewbUpa0/Ecwc+sJ9vEmLVzHyP1Nkl0D9/1mgiDMEUu4o29/4cRRKIJzRUGz9qmTUj8MVj8Q51ni9p3DHnowI2zLUp7of7a2i/vAD/hV6eu6PA8wWs+E9Sjp3/uinSjkPxqYyXKV2sR+tjIfG8vAqWrWl0yQgMeOUZGbpWABj2ba6rxpxlSJLVoVYTyd/xRNOq8Srjxf74c2DGdo7ZMPIWSOUwrRFdHy8yGs9GSImfOSSJndH4I8dBXcwNs+glvZ+Zmy1DDa4fSVG21a1jEM/WSiib1rB+M3Dz/acz256bwPLA0a88Y1Sk+CKUmwmpikdnJTZ3Q9gOVUubBXnu+XsnauuJgrJsOPfiuG5f++G5TaBZcAtaxrgNOfGZVi+4QuKyoQn4fAHcXWMUk+se/cT476ARUoezKWV2woNxY9Fa33vbjMEnki/K+Fnf2QJeEgDnBcA4cDkMSLUgYMM9ot4H+j6dIVotmwh831uFGCqlcyazN4iOSoZefHy5OATxjZahvDz35cOKmZGCLWi/VLlJCb3ZC+HMZke/XRminVfHiokLd3gGgRMUfwEk5WsuPi98pB4HId29v0aN42kZQVrLZdFFvje8cpy6Eum3iJxuQNVDQUB+C9TIn/gHSbke55IwEhlNQu2av2b1cyo5CIiUCq3bSRA/B3yeFXXjZWn1hl939hJ/vyzQQ84Q6b3AMARsGkV/SU6SF2tDPohCueigkXzHrg0mizLS1Z58soEcOT1Do/gcnLpVyPP3h3DmjSzpxthaiyjPcenNCvqxM7ntWqC6UPKiD9R3zlyn5PHFrW7UnDxcP+qPUHk+K8K09LbJDF1Q8AvH+39SAPvT99IQ5+vYZD5BsBcaxBv8azZLZ7IvfFIvkm/NFnCHM8Jf0/gbbuMk9KDCtVfy
 plY8uVoG
 NE9S6PHKaAcXBvds/q2vtUPhvmQ9DOuMIQdcANIvcAvYEtAS/2HnTrwtxzriexE9JfbjzbAo+OAZ5UEXvlAXaTk86HoidhMOj7WFeMyx054Pjquatarynhzk7gOwSHTWuxNnXDQOJaEaM22qGF+1UjhpzMCGMywaHVXhNv7hijO2ZoQ6RU+T/EQRobkoEXdxztDt+mBR7FDu8HoQ1key7anqGzMTRHZxBpBfPs7lMJ9LoYtp6WXTbX0ZLesmQMCLUK9+2I/JvyOK04v5BiBxtPLmyBSavO0WBb0KaEcn4ElQDj9OIAhYwejJbvIm/RlFbDYaCiH0NVkZ+C6dms8aB+b79c6jCizOdE5lrb7Q7TjcsIwIMOLXA6rqIroHa6L6Fzgl3UbajCriNu6d/bNZoBm1g58lq4of6OsbT5OatAeHfJYzjIJzB9Y7Ke35n20lQQe4mLYYVMYWTeVaA3dkE6mIqK1BplCBLfLTBuLFg+kLs3X3TnX+MFUPvOciah/md808TpsDZZUcRA6dMxmWEijRwQZaEt0gG82Ms5t50xKn/rNqPllRuYK7Z3XO90QeNbyjB7JmC8b2j3wRfrg8885slVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Netfs was the last modular caller of kiocb_invalidate_pages(). It stopped
calling the helper in commit 74e797d79cf13 ("mm: Provide a means of
invalidation without using launder_folio").

The OCFS2 reference is a comment about the failure path in built-in iomap,
not a call from the OCFS2 module.

Remove EXPORT_SYMBOL_GPL(kiocb_invalidate_pages).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/filemap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index e23d36b6145ba..f1b083d825ce6 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2998,7 +2998,6 @@ int kiocb_invalidate_pages(struct kiocb *iocb, size_t count)
 					iocb->ki_pos + count - 1,
 					iocb->ki_flags & IOCB_NOWAIT);
 }
-EXPORT_SYMBOL_GPL(kiocb_invalidate_pages);
 
 /**
  * generic_file_read_iter - generic filesystem read routine

-- 
2.53.0


