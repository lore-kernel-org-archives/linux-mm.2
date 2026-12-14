Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A01D1606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C2zrwScY
Received: by kanga.kvack.org (Postfix)
	id DCD736B05BD; Mon, 14 Dec 2026 09:03:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5D556B05BE; Mon, 14 Dec 2026 09:03:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C45186B05BF; Mon, 14 Dec 2026 09:03:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9A1576B05BD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:31 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1B904403D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:31 +0000 (UTC)
X-FDA: 85542756222.09.377A9B7
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf03.hostedemail.com (Postfix) with ESMTP id C166520021
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=C2zrwScY;
	spf=pass (imf03.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797257008;
	b=ETUObpE+j1pnLQPDEelX7o+c2RXOSyjZFsAd4b9YMM4sO9TSK+CmxxuRbx0bjqPHpx+zpX
	QsVOmidvKmtl+1WuZ6vLBOfpRkIj3eWEnHXD/2jPhvKNGoBWVtv//GbRVvT/3DBmPoaU86
	HBz9EgnULeYA3jjdqP+g88FoCyt/lj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797257008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
	b=14Svhb7aFq0PBFGbucu18PLz7yj7BaQgfcegkd6NCOEN1K5GkbnW2IjakzK0uJjnx+Zc3t
	vEqlEfTGHnQQdZc4LAuj0tqmFilcigJRSxwn3uJKu1m+ZVLQQTYfD0kS+bIPcnre1bOU4U
	QzvZFL05Ngu4gpQKOL4yxGiS8cfoPMA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=C2zrwScY;
	spf=pass (imf03.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
	b=C2zrwScYkWEo7PBViZ2j3v2hHKF8E9stbsK41aljU+5pr4qSVN8OTAR3MuXDmIEWPQV50j
	Ab9mbsaQZxMlFaA7axdJ4/oiwg23eFXtVeEhaWr4VdsEj+dQ/ZADYtnWfK2jUXoqJqpTE3
	GeiLk6ncn+OjQmlf/P3ypza1hTMsXIA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-226-E7_v_VK1MSu7jI-tv8-1Tw-1; Mon, 14 Dec 2026 14:03:25 +0000
X-MC-Unique: E7_v_VK1MSu7jI-tv8-1Tw-1
X-Mimecast-MFC-AGG-ID: E7_v_VK1MSu7jI-tv8-1Tw_1797257005
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso2111646f8f.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257004; x=1797861804;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
        b=lagt8L7cYyD5HzXRRKzObb9NeRECm4vifkZdgRzXUXsvgoh6Hjstd4+cyq6MW3AsH5
         u1WmqbZ4FQ2q5t4kCICZyJwovb6D2e0V9sC0dn2MIKlbI68EiXAWcx0ML0HA6tZRHjnL
         uQVyQKTl08QK/I8lfHouvYSIT0IGwYSFNQQicSICY3BZaL3G4096646ED+n1Lj5nHDzx
         cooTxXluug9uOv4KR0fWRDI2bKdWXGzxLbf+Na0rSUEe2ohI//sRI+9dfp/pgAXBC6I3
         SR11exw1pAIcJE/onJIyQtsrycLmFk4YxTkXigqldJWcp36Cp09s9eqL2VpI1v3uMOts
         GM5g==
X-Forwarded-Encrypted: i=1; AL+hErHeTFHgI/qUn8UY5pASLRQbFiOMZUheOGcluji3ZYZ2hWTGxEmr4MI08kEVcZ2AO/8BA/uvnqu1pw==@kvack.org
X-Gm-Message-State: AB4q+uExkG8AZU2FB+gDKWNmAu0hObvw5sX6sT2EogZ6X8jbEXuELzX5
	7TC+z6eteEJPX4gLrwZfXhGb6Ceu4B4fdOvz6tBczNZXfGLopoIUOyRenXNnHZFiJFIFw4rASn2
	9sW4oDAR7Lxj6v033FCjZShJzz6DOuHfnOdbjx9MIobASq5bIBUOb
X-Gm-Gg: AZFdTZdx/G+V1t3erRGrOSGiNm5iS9oO+wH1u0wsYQ5dBqOI75bEPCJ7M6kPZ3tlZdX
	SPubjMZ9NWoC1DtGCoSkUkpj085JXsWvSM78xnqpHa8VA0/Ij+h53FCIwOgFOP5WdGO8fj8yw4u
	3zDYlJtx/iD38WKc4PRryRzf3VSBDmGOdEEHqv32526S2zGXnXv+94mR6ZqUW6LrRAS/aKd0Anb
	4UIQZ70fQQs60u6Y+FqCV9LEDutuSKFDjy1Y4t6US7K/kLNKQzji7GhuyNpOS/SY832LT0+dBoe
	wMc8j18I1NSGp/DwEBW48RS0WOnfGRZtr2qHZXUd0c1wlZlLExdRHG6N4qt1GRnEVl8TRvqI8GW
	osSrvZKp+IyrLzRbZq2i8ue3E0F4Tjlo/j42Az4Gc5A==
X-Received: by 2002:a05:6000:40c9:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e55a8ce57bmr10286167f8f.52.1797257004414;
        Mon, 14 Dec 2026 06:03:24 -0800 (PST)
X-Received: by 2002:a05:6000:40c9:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e55a8ce57bmr10286094f8f.52.1797257003846;
        Mon, 14 Dec 2026 06:03:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm11230715f8f.8.2026.12.14.06.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:20 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>
Subject: [PATCH v12 09/11] mm: skip zeroing in alloc_anon_folio for
 pre-zeroed pages
Message-ID: <8fcf4457ce17c54b68e30d6a6772e0deaca5c49e.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XyxRZjDoZ15-knEfy5wUhl-hPktzPEbLtRUp6uvdrbE_1797257005
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C166520021
X-Rspam-User:
X-Stat-Signature: 8jdbje3ktw7qsz7ra4m8ww5be7hossbs
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797257008-732621
X-HE-Meta: U2FsdGVkX1/GCa6qhAlug1F6gHg1SRAdQMAKNUWp9J4bfLq3CAq2vMWfPoh3tdyuKFL1ZIJ/ZXj56nlING9kcN6QRKxfADWJFR+plnGqQobRGzboJeGoYd4La7vX4JQMhVhLKjZ6Nkhf7wE3yuCLcxTk4l7xO1TWKfBQlVmTL6ImilNS9/spr4OG/CKaqABIxf8wtlzx56Q58ArLjXZW4D6O4kJvz4u9UULQATiWY6fTjm4A9wg50xRapaKKYMOlNJSGHqddHpe+aiL6XEyAafe7vEJbN43LSzEIJrT5esWv4eptCoMgjYgJ3KcJQwSRNcp1A+kSzOBk6pS+4awkHMURQ7nkPy1HPlRbO294KDaqEGf9CmKql+i216mr9WHkXrGX38/RLpgdbLi+YW8czPVhwB7s6Has6YtGrAPlari5St4rv08dA6inbwJ01UkK4ibEYR9+apCYnJf3nE7pDeonvM/SdtRwL7d1RaUqrsMRq+oixlslJV/q3p0LMFu93l8UMuc/6y2GMivke1/St9fV72YGadj1adLFzZVbfMPVNaBvkVJ1ReScy9Q8pIiG27lyFuMy6qSo8Il5Yz6YsC19SkBR13wouJDHcK5LnWouvLl2NYulZMTDyFK5q99eB8vI28G3P0eIHlf3tz3E3anEKbsGV/NvxeVYqfGZW1oFLxhvq9H/PqShQvsvSCRY1LGeUMfehNhcSV9Eyjr89QQZJ5b02GC760Xw+9NL1G/ULyl6seBXJcvd+3xXHW04d/C912xojLQhuUjImNXZy2jVu9GqqLxXMg9nKw5TMSBZAwJYujL3IO/WSiRaoaZt6tsTTxtJWPXxmPcLhO0suRf1ytFn1FaJVDaLqSFUB6+aEyAzxmojHwYzrZvphhj5b1essRECLV9Nvw32jakwahDFEwgv+MUuQvfgy1ZHQCX1IPzfspXoq4UBX7odzp8MhyUKoioAEhYC9Jv25og
 beRZb+vb
 orDGvNblqnrOawEsFWK2qPyM8BdOg0fk1QV/iob1oWfxhtCJ5FdpUPQ9kmY3Nawb6tIiNllvZdAi7YGKsAfLIJJCer/t5krXBje2VQZ003vkz3pnebG6rQq05GcW/59A10/rWE3Xuaf3MBk66Wz8PmbcWGV9rGkz1JgUEAv7Vu3pKzxUulDJYCDY62fss1VRtTWtSkYCZjSCai7/2QCU5g52YCKQnWQgxkga5WpHJTjlEIXkc8IGxzlRakUpLdmzhbZax9f+zGxTNrT0RiB8XX1S9NW+pknSDbwUvCg6JuxdzngpEGAmapyc2QfDDRwsOelToC1bccplgpD4iTulQ/kzqKSwtjEfX3JL3M1XrDPtUalvpkCU10Pwp2y8hmGHnoCHgqE+UbcUvG18vqM30GJhfpiLHYfXHqzMqvwicDGSSfWo7B4NdzZJ8T6U8z67uoa9yGcCM9046o7xVt8PfA7dUPBo6gUSWwQDygsY2uxeioF+5S+DkGFKTpNCPRG+hRwSOus8YKP8hAFWPEgXRyjrPD/0H48+HypadtbbAoRfuj560pNi4W9XIViSy2WhL/57awegK8dofHkgpcHBSd9Ii8SdCXl8Hrmca
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initialize newly allocated anonymous multi-size THP folios through
folio_init_user().

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/memory.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 0fb676dd2bd63..5648da88be71c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5436,15 +5436,7 @@ static struct folio *alloc_anon_folio(struct vm_fault *vmf)
 			goto fallback;
 		}
 		folio_throttle_swaprate(folio, gfp);
-		/*
-		 * When a folio is not zeroed during allocation
-		 * (__GFP_ZERO not used) or user folios require special
-		 * handling, folio_zero_user() is used to make sure
-		 * that the page corresponding to the faulting address
-		 * will be hot in the cache after zeroing.
-		 */
-		if (user_alloc_needs_zeroing())
-			folio_zero_user(folio, vmf->address);
+		folio_init_user(folio, vmf->address);
 		return folio;
 next:
 		count_mthp_stat(order, MTHP_STAT_ANON_FAULT_FALLBACK);
-- 
MST


