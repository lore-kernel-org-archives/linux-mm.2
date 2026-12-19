Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E0C8606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 14:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kj5wF/ho
Received: by kanga.kvack.org (Postfix)
	id D5E946B05B3; Sat, 19 Dec 2026 09:09:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0F876B05B4; Sat, 19 Dec 2026 09:09:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFEA66B05B5; Sat, 19 Dec 2026 09:09:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 99FB76B05B3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 09:09:55 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BDC7F120CFC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:09:54 +0000 (UTC)
X-FDA: 85560916308.16.5F2C3DF
Received: from mta0.migadu.com (out-191.mta0.migadu.com [91.218.175.191])
	by imf31.hostedemail.com (Postfix) with ESMTP id A99392000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:09:52 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Kj5wF/ho";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.191 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797689393;
	b=oPrRV/ITYaEGcWY9BCr/1GuZjoAIUxboHkgryKHrAK2cPvkzW0wCVElE3moGaPhcdWM2VV
	j+fiv6cNyo9Yv4/OiiM6raFXz2TxUUhpvO0pw+FQiQ0thppdMOJiFj0F7TlDkrKCO/cNy/
	JbSoSWuzAbsGObmJXw5dJfqAIGT8eLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797689393;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2SvrHwJz63h9CoPFnDy3jBuewA9Rc1hHWb/Xjy113bY=;
	b=AxW2KVyZ0qifGlnL0GkIq1RLsEni5hamGsnfFUYOBXq8DjlbHApoHGGMGuCrB7Km7ViLgN
	CIyhvFHlkLchVMScUa9Bs4J41LoVwqQVGVTafWEBETLurZMAZbo5p5NrW9cigewHeeO+wQ
	Up2oVuZ+Lhg+dC1l4ikTOqoI1y5ZEbQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Kj5wF/ho";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.191 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2SvrHwJz63h9CoPFnDy3jBuewA9Rc1hHWb/Xjy113bY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797689389; v=1; x=1798294189;
 b=Kj5wF/ho5NoQHApBVCxhEQjNqHCiiBzLTiSKaKBoarpIjSwsdlvkgyvrP4ZukIIYcdYaTssO
 uQzEFwpoRDWP+1rcJD7qhSmvzTsjK4pxHdZKPEBIpLNxENpA53uNQKNi+ZmFzCGca4CgIXhYQJp
 6qQ/Uyp9JFJr1s2HWFSBsxY8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 34682c003040b4c2;
	Sat, 19 Dec 2026 14:09:49 +0000
X-Mizu-Trace-ID: 34682c003040b4c2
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
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get replaced
Date: Sat, 19 Dec 2026 22:09:43 +0800
Message-ID: <20261219140943.44402-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: dm5awiyiwsdashywao8rzkbespzs1us6
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A99392000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797689392-635295
X-HE-Meta: U2FsdGVkX190nyiFZLk7UEC+SMA6Q/7hiUys/uMftGb+pgsGAO1VSNaB31CIRpzdxfKh5c1VoRyKbdRaxuGD3hpD0mpYvc3CM2SM7+mxW7trEIEOj9QPkayOd1VN3NMpUrCVA/u25BKrzEOuf9UUtKBRLqEtZvaK4M33mGvaVsUHIlYW5dOnR0nRVnvIFahfJ3Cly/80o8PBYORWPZwPfCsuJDS3bi+A61WJRk6A9aAGNXKdFi6v6TPgWRD9CqF1i8ca0sYJ6d0UesZ/T3JLaG+dK4+zd9zLyP7DxGOSiHo8Jb4rDmJIXjmIw7q8BSJKVgY0jY+9dgR/7YEIK+gEM/pSTfdCPNSVU7K9snm1tVmC8jaCJOg22D4u0cfXRcL5upty5c6uDc/Orj+hjpB9sseUcgJyVw53J2ypJmkqorBR1z67rhDKVQqmGi+Tfu06fp5mmbVIfFjGMy1R1SfX7gqjiwns0EzVB3DxzVxSCU/R55OhX5kr7o3itlzY5lw5smwYvlfmHd2lFwSt8Uui/8LZ1Zh0h5tEI/QMqZiqyhChDx/c/ZOA2HeoO8GTkByAbCzZYSespi2Anfk/OGO1q5W4GrJPE0W1fWuj/eu7D8i1I3txesi8UEU8OTE6IZwDne3Ei9gzYV949weZt3rt359JR0k8ccys2ElZ2ppP3Okwy/6Lq3EcYsKu7BnCZjShvgJdp3SI8BkXuVCL4b/k53wVd6ZEJeXWL2zPM91M2aRuzbym44+jZ60txONU+k3pOZosKEISpmiVm+IXEr1CdY8xOZ1hZcjM4TJ0+ra0EJJZbmJrtHVf8MKKvT0WkuhE7VUrKO+7WTd3z3/QsflbJudml9/HypTOBQoRyT2EUo7pMPwTgPJxPzkHZQZZ4SuxJvNA+yfJBFm1ptjpRlSxrwIT9Krp3U7Ign1rbABX5nVobEbkmRswVEKQvWYol28NxPBOfiZyVDy9v+anH1W
 JR4LCm0o
 hNeC+xIm3LQtixsBnDAcrPGl83f0zpWr4GeWktaLhn0p+11xNpiIH54ez/ooaLpPLzriYQLjhuSC3yIsOkfvFP0HFGQbU7zBqdHC60oS/WaV5AW2aHn7mn9I1xd4hWXXCM5edtCQQwYDz2gzK2DPxPYP8T0eMD958xIAMrJnlLLKMDRBFSLQ8ePQHVZ1wK/FH4Ocv8FxkZBZyECoEaL1Sw2hN4W7yq7ZZ3Q+CM9Ul+iAOLlMkNupkK6rPgyHLSODEBG1kBiZGQ8V8CF/uDgy96GO9BRuo569vdxEk9l0+84LAPEICeIyHbz8Yhf74Cc8H9hhAdY544vXeg/aJEyKRFr/4tYb35dBcey8a2Jck8+b8o4kpleEQ/o4DFYFzeZc4QP3EjRy33IXx6G0Q2dGqBjwenq/6lHQoKtQ0mOghkpUIi4wpOigi/hz7CpOmxogccIhsiqN03B3xaHrDShQ7aU0n164xj7f5++Mgs9+O+5EH5DcGueu2RUjekUdPKouZlUAZa2qf+zF4ttqR6AMPIpdr/0pTvUsCWK5N2GLAddwQOuEgwySUPG0WmeOwBPVTcVVknFq//h3bVKhPFkwWZpmrhw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:05PM +0100, David Hildenbrand (Arm) wrote:
>migrate_vma_insert_page() can replace a PTE that maps the shared
>zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
>page counters.
>
>Let's fix it by calling ksm_might_unmap_zero_page(), like other code
>unmapping / replacing such PTEs does.
>
>It's a shame that migrate_device code duplicates core-mm code in broken
>ways ...
>
>This has very low urgency, as only statistics are affected. No need to
>CC stable.
>
>Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

KSM only maps zeropages at PTE level, so we don't need anything similar
in migrate_vma_insert_huge_pmd_page() ;)

Reviewed-by: Lance Yang <lance.yang@linux.dev>

