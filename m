Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B24FA606A32E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLjvB/tL
Received: by kanga.kvack.org (Postfix)
	id BF7B46B05B0; Wed,  9 Dec 2026 15:20:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA8586B05B1; Wed,  9 Dec 2026 15:20:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE58C6B05B2; Wed,  9 Dec 2026 15:20:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8C6F56B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:20:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 26DCA40535
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:28 +0000 (UTC)
X-FDA: 85525562136.18.5A60595
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 683F2100008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KLjvB/tL";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796847626;
	b=G0yDc5lmhrGNXtK2kKldWB+HX5zx6pWTZPq1AUOQ1dYON77YEgO1s5PNDHgNhAlS3M8kZ4
	bNOuCCpiIHY8fiJSaSeAO/3N10SW5uC580gHX6KwUrJqCjfhJDt/dTLdIx5BSKzGm6XUnE
	PPQkx8sbP780sJL/fswRolc9hYC8H64=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796847626;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=i8JqIA6xJ0aGn5I2uOk/Llt1RTwtrSrJotT+mIbM7qs=;
	b=8Bx5KdcauVPTTMElPDPc84Qyh1rz2WJjDaDjScqf6IFSvx1odu3OXawsiuUCALGrKKPW43
	hOmeUZ5qpZIeS+XiFKyROgIPFWDSfrI1TTCcppzr2OBh2M0upkLKSaVyguFoArcvmplxFR
	/2WNVzIr2eZSFAWoIO3guf50R8NX25c=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KLjvB/tL";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6851B440DA;
	Wed,  9 Dec 2026 20:20:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EC61F0092B;
	Wed,  9 Dec 2026 20:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847625;
	bh=i8JqIA6xJ0aGn5I2uOk/Llt1RTwtrSrJotT+mIbM7qs=;
	h=From:Subject:Date:To:Cc;
	b=KLjvB/tLmsMFF7rETKoA39ARyJ1ruyxCLTYH7xOcoYbAz4wwlGCiBNBs1FilKHAe2
	 U1XeFvSYrDJnatrleBzZb369e8QbGUGygw9iQSFRyD/pQi+BfKyhx37ioJIG/src7a
	 Wluk90Rq9rbDnLVhhg2lFDhjTB8tH27WKzlRIGsxh1sL2XyPZ4e7WIfCB0OPtJRJjK
	 DsIKfD+iiJOOWFMypyHn6X916+m2wVzj8Jt2B04gRi1T6Z+9O9dUbBRM/3ZrkOpS7K
	 Fv+ipKiwqd1cPyZmyVFgz6RFDFPotxICJ4y4Dqv0zSt3dPYv3GcXxARATsjR8W+LKN
	 4VVsA9trR2jfg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 0/4] mm: only set the refcount after fully preparing pages
Date: Wed, 09 Dec 2026 21:20:07 +0100
Message-Id: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KsMf91AJqKVXEWktMmkxkVaMqkIp
 XcXdfk2b4dKzaLwtKPKK2teCjxxRwiPscxicoQnOOsu7OzVqLRhHWcZqqSwbKVJNBxPfeodn9l
 O6AhrlZTfv/V2/1u36SmhfSscxwcHHPjSdwAAAA==
X-Change-ID: 20261208-set_page_refcounted-1d37f721510b
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1362; i=david@kernel.org;
 h=from:subject:message-id; bh=00C2ay6g3wcfGZE6Fdb2AYHhzPQpAfKo1Ew0A0ruRqY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlt//pt4xxtCufrppSvboybh5f5N7UZV02op7Tv5fIM
 NVfdPHvKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCJrbjMy7I3/feQv3/sDM5Zb
 6y1amN39go3Ru+uA0+GUe28Sz546eonhD0cKY/skHrOaS83iUyccMWmOtGefevwo55awn/Wn7xZ
 sYgIA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: r5bfrixce5nsg4h5bw3d7f7dxjh6mzx9
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 683F2100008
X-HE-Tag: 1796847626-494920
X-HE-Meta: U2FsdGVkX19xpFLKEbrFe4tIokDLWgkQnBnaLbJkr2soNOBWnzhuUcZjYqhnGSLuxBp/eSQS61RHFe19BshD7BLm3xzBbwiNgP2yUyLeV3PRaau9WQrSfIJHf2zicPhmYWsrFRGwx+YsCCS4dh+m3t1WQ/ItOVVPB28Zzes3nhPWwnBYO/E7KfPbiCaaeUPn+gkzH06PGKrLjTFzhdeYyS8fT04AVEzfqB8rE0KRF4+xBmXQrVMITEd4ulc6vX2xs8EzEGLai+XZWYVlHF0HGQdcuZkp5WmZJfdD647z3ZaJ47RViHxQbrobCNNrr3FtMW1usCc69kvX39f/0Dn0inAVY+hMGq6lxYH/fmJ/ApFPDmyS1xZKx8aT16oCXNwAE56n/flWS2+ABIjF5MLAwhdouSd+d59YIzUdSFLHZ91TRzIMnYGFXLlnBNciTHUg0MNuY/oazKMEvaVz3tQyEHc6bbNj4VcaqVZqrYiEBGuM9jJcdmfomf3lyBDuShpP2e7docKDerPuAWmsZX6BKQcDH9dBFgBhxPnAEEXxAFB5CXCKFKavFR/x9qf3LKM7/5AOAU8DLQSioOVJu5niWMMNE2g+Fcgno500ptcTyY/aPMedOipWw7GWUqkmCAOYfGhYbv4JsFXJWV5K3havv1IKBrlU7Tnrbk1ai3SGX971ac3YpPW44j7aY8Yc7Y/uQXse+EhqEOG7k0RauM076YGS0IbBbItDVoTBf+40ge6wQc7DAuQB/8JSTKgOhA7rhHe34PUUhNQosdzeyePuZTcMrfOrnj0Q5EhMTZ6iSSG1WWojwP9WbJQr+HHqi6Jq78FT0O+iUakj9kyfMMD0+J9cuiTYjJRB6jilnLQmpZIPleA0yTBfsFxSl0wPK5urwmYhdU2yN6kTCH2+z2Xiu34LVF7WVggvZ+A3pErgYEdoyB1sL6/XPKq86ZnyiaByLWmZh1xm3krjhGW2urC
 jVjjqAxH
 uY//cx/uXYjgSG+bnONPhkucbmOkpnRJcrxrNKr1r82kOsLvoiaZYMdUdgwg+bKR/fRanPsaCulYawHyZqJgNRs+LBETXWgCvvalBZMD6xTeJdYqN2H0GSMO4AV8IUMkUAsKNaJCgPPWHU8a3X+uRMclnD0O23NkNmBBmCyKhSpeGylGxVywbx7cceenZCN25gm+FGbQ6/faq3mqYDkb4MiWQqpuzqadJDR1bz4TLt4L8h44t2Fe3xP3Oy0/k888ZLST6jdVyMf9+rbF9D5MR5QLZoWgCASezKJ/+IbDk/FBXi/APMUjWeU/JsjR5bAIMwzpPXereTdqr5CcVqvKDf/2PfXafcs7S0GnWcWVBF1ADOO9vjIBlr0+gcgVIjT/XOKa5BSM+5+56mTQI4Jr51vPQdwbgGJ8+X/FXD9R6W+f4vuxv5rK9YXUPo8jfDq67ISLYfb+d1LnLpsF49fFXJR7YmbjFAd5NSYRt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

the issue in #2 was reported by AI, but I concluded that we should do
this properly and always initialize the (compound) page / folio before
setting the refcount to 1 and allowing for speculative references.

Patches #3 and #4 are consistency cleanups, not fixes.

This should likely go through page_alloc.git.

I am not touching kho_init_folio(), which also sets the refcount before
prep_compound_page() (but the refcount is likely already 1 from
memblock), and callers that call page_rmappable_folio() after
set_page_refcounted() (nothing relevant should care about that flag for
now).

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Chris Mason (1):
      mm/compaction: call set_page_refcounted() after preparing the new page

David Hildenbrand (Arm) (3):
      mm: use release semantics in set_page_refcounted()
      mm/page_alloc: call set_page_refcounted() after preparing the split pages
      mm/memremap: call set_page_refcounted() after preparing the new page

 mm/compaction.c | 2 +-
 mm/internal.h   | 9 ++++++---
 mm/memremap.c   | 4 ++--
 mm/page_alloc.c | 3 +--
 4 files changed, 10 insertions(+), 8 deletions(-)
---
base-commit: 19eb226df2a55785b9234d086fc69673fe31e671
change-id: 20261208-set_page_refcounted-1d37f721510b

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


