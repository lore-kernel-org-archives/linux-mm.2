Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5672606A339
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jYR55QRZ
Received: by kanga.kvack.org (Postfix)
	id C93796B0601; Sat, 19 Dec 2026 08:15:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C447E6B0603; Sat, 19 Dec 2026 08:15:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5AAB6B0604; Sat, 19 Dec 2026 08:15:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 562BD6B0601
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:15:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CB7E91C3EC4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:15:18 +0000 (UTC)
X-FDA: 85560778716.28.B6FAF48
Received: from mta1.migadu.com (out-142.mta1.migadu.com [95.215.58.142])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8D6A812000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:15:16 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jYR55QRZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.142 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797686117;
	b=pkK+UjLirIxZ0+STBNDlKq3tsfIXdOHOSYb11MNIOmBi3bLEERnTjuZCkc7KVkb4MZnCMz
	cLY7XwYBQcdlkxrcx8oqd2XEPSYirbiwW6ljRXrr4yZFEwxGjZsVSpjG9526aifFk82VVr
	wek5c6ZqTHi3jxlqzsZQpinTIVgmlOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797686117;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Nv6l+JpcfJ6/C4C/Xx18omHmcYP5JOnqx8Mo6F75nI=;
	b=jGR+bUBS1/z3s8lAZxTq+GQe2uc6AVEnRzLyBO4jxcigTy+7DL+jmWYyLE7ABLGT1M13F3
	FDa8jlOSuxmOvTTY8yQHziNfqoJ8Gu/3EL1HOhjblP0ExMNGRVUmDguDb53xD90BVKXdua
	oKsrGSImRhdnnTjE2Kd1rzsJTXhFbvE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jYR55QRZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.142 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4Nv6l+JpcfJ6/C4C/Xx18omHmcYP5JOnqx8Mo6F75nI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797686114; v=1; x=1798290914;
 b=jYR55QRZhP8LHM3Dj4dDMY4ZtDj0ENi/Sq5gD1VwE2P1/YZFOfsYMAVVqq7O5cAGOvrTgorr
 5Kv6NtoasYIRZDWIf7ygoOTo0dL5ZhQCjRC2TS9N5kHVcaDXJPfrC9V9kwx6YTMY815d0+Vrzdk
 ZIeLepPkpegjR+S07O1rD5Qg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a8ea9eeaf45294ac;
	Sat, 19 Dec 2026 13:15:07 +0000
X-Mizu-Trace-ID: a8ea9eeaf45294ac
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Date: Sat, 19 Dec 2026 21:14:41 +0800
Message-ID: <20261219131441.36408-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8D6A812000E
X-Stat-Signature: iy8kqpht1zstz934sfbh4jtjhif5suw4
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797686116-21405
X-HE-Meta: U2FsdGVkX1/Fds5xwCFzT1qmprD2AerybOT55TwdhFXPV0lpd9qlqpLVY5suPLO4qfiwydDvnJGns6xOGcE58n7TGlv6VqUVHNI5t2bzDx0LKmEFfB6izc8WSyVNh0VU4K2nb3zhBl8RGHhpdob4F1YkAsb1DOYr2LK11lVmM4wIMZuGbo82dUVj0iJg0j4bj/M4diq5JCOPSKRwgYmsg8vGv+C9lhTMTvlZxAsGxjlfTdn0/quwbA/YNMNIkdchnbBOcrvVwFNdw7f1nCPn4iY6cd/CL251+ZnmJW/rHiEEHkCkn0vfKhojWcyKjBORfAieC4ELSd1hDhqT8W/0z9c0qY9+Smtr8M+DN5jjo+K/pheLrc1zB5SsuOYfdiZC+XIM9TN+xcN8gZHgGECHNLTOa0akcLfAFJ/mVkvjuhXbt8jMmavepH1vS0Y3KOR+BNm5L+4DjeES1Xq4f5w903g9bpYa/nz8ln4yq/Go/Zr8fiRbOJdVPdwWGLT2kjXnxBlQdqEE6ECbotnsb1XJX4M9pR9dXghrF2iSn9bdeQ5ehwFMa2VftOiArwNMagUxUT72yEitQHY/GJryEZ6ehOYj98rUY3PwpZc3Y408baOYDR0JhaCiW5SHRBeANkWVs/Q/PZmH7HycNEtLblN3+cRx2nsK6IiegF7m5vjNs8YsCGdegIdJncTmiBEZy/QQuUA1jcGdQLI6tF/LZq2VlJVFDWvT747oqKIXZ4Xjp/klt/1p7wR0Bk4V1YS50o2vspSWJU3BKazFnr4IBUHxEu1GmUA1AkzKj632GvGJQ+pYPyvuQPToV/IzCFupPqwmEFghqk+w+jNz/XLVpUcgm2skLEg+nnE+wqft4qXtIcvM96gbFbH9jf1aXJ+5cXBumNPo/SdrOeTG9p/Kxv3GCvGkC7iqPMZhrY7G70tl4KTRadEU0nVRbKykfV7bZ6AaBFT3gMK1OFeqr2ZROsj
 XRQWNMXP
 5DEAOsU/5g5RHuOMmYC0vsl1D4DVpqC4MhmMy4ZzHlrLDBDjX75NK1xOOOTCWf51Cca8NKh4QcjBYtnGDkhCAsA50OzXa3ypG+gecxjzqoKShrLLLnaLpHj/XESdwwPj82hVYDScIbbvYDizn87i+ehfbK/GODEf2LctKP/hXNWPfSQwdlldXuEpNtCypaGm7qHG8YerVjP2zmRaKjmKvHHVAcx5Xkj84LwhWqE4rOIesBKpB056V1thC8akG9U2X42iUPbZLNpHj5iJCJNbtm1ZnovIiUYWOEz3tHZFGB+Q9V+Ajk54kGkyy9gCk0DQdbZoIbK5N7fEjMdW5vqXnsTMMIbmrlbzKb/4SJrmGGlBpYBk9XP3xfqyvKk7GuRkS5Sz/hX1YAh3Xtd5+ZxZTwf+eOOHwNCunO5wiLDjoWdSmL3SgmzdAw0C0jU+v8IKP/Nrghs59TsuXaKweKimmJjAW7vzr2GySYX/NU9/+aQ1FThdCaM+FML9m9SU+KtVS3DWvo+ehyEETLICpgaxsQgMcLZEln6tp+o3syeufrqg01m4InXbY7uulaCIB5RI9KYzJOCuqiiQYLaEQHNE33UjDVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:03PM +0100, David Hildenbrand (Arm) wrote:
>When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
>device-private folio as a whole, it tries splitting it.
>
>However, the fault handler already holds a reference on the fault folio,
>so if we take another one, split_folio() will just fail. And even if it
>succeeded, the lock and the reference of the fault handler would not move
>along with the fault page. We really must use split_huge_page() on the
>fault page instead of split_folio(), like migrate_vma_split_folio()
>already does.
>
>Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
>so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
>splitting makes the check for pmd_none() unnecessary.
>
>In migrate_vma_split_unmapped_folio(), drop our reference temporarily
>around the split; the lock and the reference of the fault handler stay
>with the head page, which is the fault page for a PMD fault.
>
>Factor out lookup of the fault folio from the fault page in
>fault_page_folio(), so we can reuse that.
>
>Reproduced with test_hmm by faulting in a device-private THP with
>HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
>-EAGAIN.
>
>This has low urgency, as no in-tree driver migrates only part of a
>PMD-mapped device-private folio on a fault, and only test_hmm falls back
>to order-0 destination pages. No need to CC stable.
>
>Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
>Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

That folio_put()/folio_get() magic gave me pause for a second :)

Reviewed-by: Lance Yang <lance.yang@linux.dev>

