Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3C8B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ExyGZVAZ
Received: by kanga.kvack.org (Postfix)
	id DFEE56B05C8; Thu, 17 Dec 2026 02:44:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAF0A6B05C9; Thu, 17 Dec 2026 02:44:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C77BF6B05CA; Thu, 17 Dec 2026 02:44:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B2856B05C8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:44:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 363BA140237
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:00 +0000 (UTC)
X-FDA: 85552686240.30.4AE85BD
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf04.hostedemail.com (Postfix) with ESMTP id 53BE140006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:43:58 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ExyGZVAZ;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493438;
	b=b3RTCDHSAo4mzYUVKJmkGMSjaGQEWfxTPAwcXwlFiTBzjvfr9csB8b6OC8E28CKCc+qr0D
	zauZ+oe5v6/OFsPvUxoUDelRerM/fRUqLmeppNiqZxGZ91uIprozMebLkHnEXqia5zGTJo
	n8E7eX1lFtAU9C+mMRbAUcamuG8pH5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493438;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
	b=wiqz0IBl+ejkI4bZFfEaQL5+0cYAIipSqerMktOt26OjObTg3jtAeqY1xTB31tbidPxeN/
	c/pw1vZqt6LVpIvXFuml+almublrGT4lrUfpCxdsEtanLhvH78MP7KSP85GJ5pOOtmBxsX
	MRUuZbcj0cqxAnmSnRvhWHkvbzSCztQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ExyGZVAZ;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5604006459aso4075871cf.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493437; x=1798098237; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=ExyGZVAZpfirpYF7X+J621qVBH4ueZH5b94KNa7ZhGKyxxQDEPy3WKOrh7GTimZwv1
         8ohCd9TA8Ik2QaB7cO4UpdB3IcIvHC5oMb61iyD3sy5OXs6EYxwbPlxac7XhYxGrw9ck
         0ZJ2aGWv5uUj23nrR3asWISld8v2/mq910RVgqYCAtI4i0A766ENRVEuGJOFnTHrLnHY
         MouoJeeFQ87ReNMZqVVOoJLKOQxbL5QFEj7rNnj58ChF375ip5+6liUoQ5cht1g7oLqz
         1QAI1pY4jexMaAGvKQiXZ2YPK1JSr3BgtpnEdeLVnOn8pVSyZEYrwHuOe7zC3DLo2CEK
         P2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493437; x=1798098237;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=JFGuHGiHuAyuFYlGDMeVLiou4crzCrEmVyaVfUqVhvNe4sNcYkCQsOGCmnug1tnAPL
         N7J1wJTGWQnYstbhUztXXbG8J8cK8zNXmutOs+9x/oTnZXsnHYTDuvh6+EIeSFkpvA8n
         T8uFlG4iy0oux5FU1MidDlfFSjn/I1fOeILRsdm9PJVHhfbHyIID9iZU1TIcqvJZzKSm
         O3e2//WuDE8A0pLQx+sanOIaUyxIxwufKbGbYoSzZ+lDO4nCOq0iBbQeHV5NPxbSE1lk
         3qy9SZtlqgsjeDPGpEBY3ZOMBUpnCeJ5NoohhXYKWUSFAca4f6hLyG3ReLqgUFAMJOXO
         1vJg==
X-Forwarded-Encrypted: i=1; AL+hErF95yTXo8igJEAlJcFWqBsaK+ruZ+C6bfmiotd6uISfk+o4C+hd560BE7kvsA91olZA4UbRSB6W8w==@kvack.org
X-Gm-Message-State: AB4q+uH/le2iG4+UTKfEejliTRSO/+Rjgjd2Cm38jSkjYrL5RiYYJsqX
	c/8qOYapG5V9nkHN9yleV0TcHZpY249FhvKKX473t7dMfiUvbFQMZMlzvdbKIVhtnV8=
X-Gm-Gg: AZFdTZdZH79jABZ1c2QqhH6TpWWqlFwPTBF+ioaYXU7V+FCRmsZQOQi9pzqtJZwF+34
	k6f8LweTfCntC0EoIC0GaAnlk5stYyg6r75vR5KpHKFdnPOdINgC5WpDFF9z3pqJj/6Cqlnsueo
	kac2qZVGeycsjNo6pwLOm1C1t8Yp3daPTPgWfqrTLEH4QvF+ByGugwOJUukaUpboS5fVyWwcyc7
	rqAcXJed0lqd9TLezwGF9j1/4M8zFZvF+KcLHNJtF5pwOB0HnX5timtrL4dMMNM7gSgXG/uV1uA
	1Qf0SUKiNIChb1G/CTtrOpofuGvwkQPYF6tNRCRPWJfUQzDeOqed+lLlSv6+zZUjY1HcAjpTrGh
	0SSF6uu1PNNGRjSCpnjIGe9KrUX4Onn6KdbuwiTwThGkQ4X58p/bvP4psBZ7nvTfhTwH2UVv1Hl
	+zbB7c5BJgEJOEiDp8p7WSUddvEu5iFENA3yp1u1sBFJOCbEfqiIghN9TBd8GFSmxwUzL4BPzam
	AZMex79fdcuTwp0xy08lt8F8T6ySBSPAe1g/DnQsWfqbhqVmea9R4qmT2XH1ZlWJQGL/rBRkvpP
	KKZE60KigYzwaHPnU/qe7rPj75rOu3S/578aiUB3YIlEHStMII3QaFbo14rDUDO+aEfypSBME/J
	lYcRmultYP3RK/mkQbu1xPZjBinU=
X-Received: by 2002:a05:622a:7e09:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-56050aad391mr10350591cf.27.1797493437321;
        Wed, 16 Dec 2026 23:43:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm39016331cf.7.2026.12.16.23.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 20/28] mm/shmem: don't read zeros for a hole filled by
 a racing write
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:43:55 -0500
Message-Id: <179749343573.2329398.12160304307245022865.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 53BE140006
X-Stat-Signature: abd6jnaecixdwhgsigqm8qenrbqqzc44
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797493438-235884
X-HE-Meta: U2FsdGVkX1/SlR7o9OKZKHL+HgHzc61PRJnejSfiK0SH/d7AszGFRoUZan1e+wlzXRi57oPzdoYZFboqTK8kc8DbpcI/eje/JM2lVyU429lsvazeNMHqd80KfIa3zh//A2eDTRhOtdoYDlHZYDIEngD9o7A4b1YJS1PIKOBMjw9OH042uUKqjKlLKCQwddN8yNX7SOJ3w6oqMpgzNsqnSLeRX1bizAsUjjETkWVdiKdvmCNcJ/E1u31CAEpwxbFjmUyoC9hsE1DpZSyaFrt2b7tUapqXknBthwWxq/03Afi6zjCeIIOIDyKiPTPiN58cS1dbpRQKbKx3Y018299oGImWgyaZbb2gMcvW+5DqzwpwacenEnnEq8ZmqcjSMnXow0AVd22Vc7FSTIi5WBur/jvHlXLaW05poOP3c9X+xRSwQl6f0KB3a2pqESdQ1GV+T9JUvS5j92AtOqR2RON8y46lDxR4ngcLjtX3lvQH7GRyLXJWFQUE7j7fxCW0kYdmDFWhz0vuUgsdx2DciCrr3e1BEBu5WWpngDJmN3c6ak275FceCX7nSPCzhx9evs1p5YAooZB0BDrz5c8wAOQjW9lpvzzhxMEXfORes+e3UjPz1SufAdrkqA4UBNpFs4yvcPnbo9F9xJLAjSyqtHOgiaX+7PDIcBDVUmV5agn922+9pK6qvryyGSuJfCZmVUAZ76fEjYhfK/4N53aVrSpawRRo6BevO3yE/g70ZpuHHzdWTLXpWFmTm99R8q++KuNGVRtgazmMi4S7K2buWgO8jOPiwxJhRJGAp6Nj5gn5uL86CHNCu0FNUMZdkozWGcnJbJrutjs499J4GzOSe8psXjalnTECQD0J8U8tUbiRYG01vs/uoebuIh3M94El6aM1ME1YNbHdTVUp1MGF5+gVQy2fbY548nuHtYCxpdDH9T1cBboWfDPIIE6aDs4ahBR92tM8wjG9kg115QR23BK
 kk4KhTQg
 nv2TUzi5Ds2236UxhRhW/FBj9Li1QgTGlXlx/bwVrdBZPQ2YAOtBKRkb3UHgaJZS8mH/lxPOLnBrD2W8az2Zv6rZn0ZS3PnGb2s1K6DnfuPLuqeE+3YXk5+FKjmdh2z2oywZSDsJN0l8qIGYVPXeGhYL9+ltNWDznpXwbbekg5Td97My2UTLLJXQaBiMPFpaZfqNvNpBVWGt3ZFOC9BfWiWNsPyukpT1CGadrUU+fhmVHrKFY0w4p2bKgA5AM2YJJpRyEk/UFPx6v1j6PH98vpMpm9cMDBSTZkTzBbMMvmYZUYACugKx7ncJgU7mzKUJeDup23KHt00sYN1GHE+CsqgPESV7tBjXyMFOJoFxyz8br8P9gmQUA3Fx+YCE72RTmRqGb8lFBL7gJ11Z4V0aHSZxcs7sPk+9yjovMgSv/XrlfMVBzIR3wXl2nKGZGyVKgZsGyPkoAPOR63MPZM3/opcyhs7JRq5jehHsuJmxYijknGf/3LhmAu4ksanXOJLmZ8qdcGEin4ZryZlQFADsYvOQghyVH6FNGCOBrwtdnobZJY9lWtPwgWdMOxbcZx9NbprTqWZSXviFRvh9JDAARXaWhcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_read_iter() finds a hole, it zero-fills the buffer up to
> i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we return zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup, using shmem_reread_isize() like splice does.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/shmem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

to make it easy - auto-generated by my testing harness

the comments are slop but the code is straight forward.
It just deconstructs shmem_reread_isize() into the two relevant spots

this passes all the reproducers (patch 19, patch 20, and the race i
mentioned in my last email)

-- >8 --

diff --git a/mm/shmem.c b/mm/shmem.c
index 8b0bd5ae8804..f6c1c18f5bdb 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3728,18 +3728,6 @@ shmem_write_end(const struct kiocb *iocb, struct address_space *mapping,
 	return copied;
 }
 
-static loff_t shmem_reread_isize(struct inode *inode, struct folio *folio,
-		loff_t isize)
-{
-	if (folio)
-		return i_size_read(inode);
-	/*
-	 * Without a folio, a write might have filled the hole and grown the
-	 * file since the lookup: don't return zeros beyond the old i_size.
-	 */
-	return min(isize, i_size_read(inode));
-}
-
 static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct file *file = iocb->ki_filp;
@@ -3769,6 +3757,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			break;
 		}
 		if (folio) {
+			/*
+			 * Re-evaluate i_size after shmem_get_folio(), since
+			 * reads (unlike writes) are called without i_rwsem
+			 * protection against truncate. Do this while folio is
+			 * still locked so a concurrent truncate + extending
+			 * write cannot detach this folio and grow i_size past
+			 * its valid data.
+			 */
+			i_size = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3781,13 +3778,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_copy = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			i_size = min(i_size, i_size_read(inode));
 		}
 
-		/*
-		 * We must evaluate after, since reads (unlike writes)
-		 * are called without i_rwsem protection against truncate
-		 */
-		i_size = shmem_reread_isize(inode, folio, i_size);
 		if (unlikely(iocb->ki_pos >= i_size)) {
 			if (folio)
 				folio_put(folio);
@@ -3955,6 +3954,13 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			break;
 		}
 		if (folio) {
+			/*
+			 * i_size must be checked after we know the folio is
+			 * Uptodate, and while it is still locked so a
+			 * concurrent truncate + extending write cannot detach
+			 * this folio and grow i_size past its valid data.
+			 */
+			isize = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3966,17 +3972,15 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_splice = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			isize = min(isize, i_size_read(inode));
 		}
 
-		/*
-		 * i_size must be checked after we know the pages are Uptodate.
-		 *
-		 * Checking i_size after the check allows us to calculate
-		 * the correct value for "nr", which means the zero-filled
-		 * part of the page is not copied back to userspace (unless
-		 * another truncate extends the file - this is desired though).
-		 */
-		isize = shmem_reread_isize(inode, folio, isize);
 		if (unlikely(*ppos >= isize))
 			break;
 		/*

-- 
Gregory Price (Meta) <gourry@gourry.net>

