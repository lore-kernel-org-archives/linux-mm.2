Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63777606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lY6NQcoN
Received: by kanga.kvack.org (Postfix)
	id 74C716B0759; Thu, 10 Dec 2026 04:08:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FD6C6B075B; Thu, 10 Dec 2026 04:08:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63ACC6B075C; Thu, 10 Dec 2026 04:08:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 33BDF6B0759
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:08:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AE9A71C3C35
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:53 +0000 (UTC)
X-FDA: 85527498546.03.AD88FC9
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id AF7A810000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=lY6NQcoN;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893732;
	b=gQrNkaAi+l2UpViwvhNJIzlHagtrssAmOVjb5vNu4rGZRP/h/b5o5eyi64l2WQPIrXH9hB
	0Dyqsnl0XQlbJENwq17VZChI+hZNM7LandncQnN2TE9KW1veIJuDSW62b/Zj5sgsPJQIzI
	BARK6+Pa9N/agZEr5Bu6qQVDtH1gQQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893732;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q0ENeQWoFi0+OTvLfpcNoZhd1jxeW/MDx70cNNM+prs=;
	b=Q5P/c4Rni5Zktm9rhAJTx12yPQQOu7K3BJ/T8AhoM051E7Oe8Iuja2IuQB/7DdgOae+8FG
	wn3+mG6bumeGwb78rpHGTcTJkqLjlqUumf79/TYTLIMNjQTR7ggu2BBvt7AgrZlNrPDiU1
	tXIoPyE/HRryMx8RM1uQ/m9pjJkddNQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=lY6NQcoN;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3DE1916A3;
	Thu, 10 Dec 2026 01:08:48 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 87D363F86F;
	Thu, 10 Dec 2026 01:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893730; bh=d7S5Vs2kXDp+FcqcNXC/u0xiYtmOro/Ad0DkhT6bnCw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lY6NQcoNwNT0Tqhk6zPGle4ZQURWfshhAi9aUHpfjVyPJbWtntKOjbbERkaYKqDcx
	 Pcjs/ioQ3d8siMojwyWM/nMfac62bJlPlZnNDW3OfeTOfqNJLm8xCU1EhRyueiZEV+
	 FGO7PNSuQXJYMxlm9umdiwncuvU3jdCe9jsxK/0o=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 10 Dec 2026 09:08:28 +0000
Subject: [PATCH v2 3/4] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-infinite_mm_populate-v2-3-e895230d07d5@arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=968; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=d7S5Vs2kXDp+FcqcNXC/u0xiYtmOro/Ad0DkhT6bnCw=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrGmwXBsIkogOCnoOEWmIm0fEetpTrKthbXpiro
 5T0K2CquXKJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxpsFwAKCRBt1cPRWsUx
 MyQJC/9FrDdsAepr2+vPRCzEB4E+Fi/s1d0UfNLJy35zF0LUhUvdtZzJDgjenRsP05bpbuOinUA
 koPbOqSgJ3sHZgaI/WgdEPr6Bom4m0TFFdULQRxuGWLSQ6Dv8De8I8y8DTOxD8T9AJ7T5pPhqtI
 lyoIYsXXenOjmv43QjYAAec+ITKOSBzz4ekgMiB4XrbBNIRc2bw7/8vUZ+zK2aW/rp/uPxyDtUC
 Ydbv43W8OSJBXXz0R9UKMXG+GevOV2yvVOQO4YWxwXAfjUBlnogfvYq3tXG/7MUZLLc++plEMtP
 C6DKXY1vzlrMN6dX/OR2aj+zZqcBmb1ng3kplGMO8UAxtSCIv1UcKntBK4Cz/CdP+p3HwSVqvre
 JESVB2Sd+AHTcsY8qEqbfLb65xy/qlVjIKrh18RV7FfJ7BLx6M+TloN0J2lu/BvgRtpGqm3Aoxt
 ZqC8IToBT54PFGgIiy7ybolOudfw/iyfWS23GLP9giW96vr7FruCkRWoaOtylTOhx7Plg=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Queue-Id: AF7A810000C
X-Rspamd-Server: rspam03
X-Stat-Signature: ak6xezcrhumcmhcowxwom7esj4e85355
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796893731-630685
X-HE-Meta: U2FsdGVkX19Xtp9QCcceOUOhYRoqx9YNrnJXl7Oby4Wgf/BlQfONTu/gn81GPQVJQkEUwhC+KHvixHzLTYA6w6zKucY664InpIehG8NbF0AKcamQi5htHhgMaLWl/1jKNsS8uW736FDDEyZODtfG7kiXgG8JTZv7GuvFsjIWvsfe771ovbOXATUaL3Sc2RTdBKTsyyqlRnKlCwkzH5iAZzSEm7uk0uJNr0vGt3ImXWh+OFQzd8+J3jLhgGUz6HBlPuyW+aLoTL/s6ZZnS5le9PBJ72wtmcCCclI+dBrs+2Tf3uF+Q/ClZeV+Ak0K858/3D2SlvYb+dEYpeJupNZ6V49H5Vr1SFcLc7MfaBqL2ge96aggYc0D2lP/8jdv0drXI0KL2Kq1KaMpfDbyR0uD/QpRQho3o+x7c2+DMwM39SjN+acpJNyCcbHly7qCAsQ2r1AbW4skK5bXW0i/8UGdN41ztJFsuYrGb5C3v3cGtXecxduMetkcjzRLklkKLbUe8dMKxYUHEuGknfr6PkNLKzwjyxiqbrkCUzZ/+z+p34UANzy55Cx6gA2P2Akiyu9sfweg1kuHB6h8yOUdutYkWubqaDPp8Nxt6dWltvPXYpzx5Gy9q1190MxA5TCGtQ91uG2gBzvXqiDJCxy0APWgjl0vGGIRU8OpYdQYSVx40i+F8tbgXjsyVKpTVUdSBjNU+VoosSOiy5uu/Tu/plQlfjJW0c78yf7+TPOAGGJSQFaL9Ii5RkY7XA2WNca8yUt2pRcmeTA9vXsV5YZqA5dyWQynKnXOPCGV4m6CQgYSBMmqvxPG6+gPpuc9kerErpDdkRdYAeljObdqMXYI7fueToTVvxICqFR8D8FYY5IyLwQF1LzYpxIU1ZzPvIGkdhw5XiF0Ib1lkBkcBao6qUzofBtgU0RxjFPpzB597eUyPeR/wvZQduVnYzkZygV2BvO7xRLN9ujWLCiPmzVj1Yr
 URZi/xg/
 eWY4ENKu8T5UuY0ek4F7EqPiQb2U3hcDhH/lsUJD6kKWLKTcvtBu5wOvp2n5MB+fDOEGuY8SdcZZFRFWhwoFdhRggcg9w+1hA/JqLVUrJVJT7RK5Ye9jiwC0ci9HRAygZKqnE1O1aQeuEplRoC1DLyBaSEEH3iF5YLiOlYBASQELgLfkWJCKLK6zopOF/dWPYrwkzfxIcCOir7oKUihtDbhD7k9YDshTwgEL0B26ujWWUcX9Huj5zX0COCMVO6IRyyAwtfcoUGfqkKwX3QB2itm6LbmaQ9OWm9kMdMa1NR7wZJA9Pz5vfW2qyHHL0fD/PYLrOJgmCYqQCjZumejtwPA/0T4KEGlduXkyPXEDCs94F5Tw0UtGv2cSng1WISse7ZWAXaHg/+iPaZYj9nZphKfoLNhjFP3xd8pnCghOpzKlsdcIhOPqTkDVoQcYaxDE+bF43eJ+9SfN7swrP/1KiAvmXDG5pcmIGf2Mvao/dsRpWZIxTLLpIDOHfDfLEYbMQwmk+zEcpAfN4jNYPLHjzSn1VfJOB0FbxNkoqwv2qzDF0Mk4Appg4aD5c+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__mm_populate() acquires mmap_lock with an uninterruptible wait.
Under contention, this can delay task termination even when a fatal
signal is pending.

Make the lock acquisition killable so that a pending fatal signal
can abort the wait and make the locking behavior consistent with the
retry path.

Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/gup.c b/mm/gup.c
index d8b19137cfe61..fdceb9ef96c22 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2050,8 +2050,9 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 * Find first corresponding VMA.
 		 */
 		if (!locked) {
+			if (mmap_read_lock_killable(mm))
+				return -EINTR;
 			locked = 1;
-			mmap_read_lock(mm);
 			vma = find_vma_intersection(mm, nstart, end);
 		} else if (nstart >= vma->vm_end)
 			vma = find_vma_intersection(mm, vma->vm_end, end);

-- 
2.43.0


