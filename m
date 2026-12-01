Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 050B4606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mAp8jQHM
Received: by kanga.kvack.org (Postfix)
	id 7653D6B05CC; Mon, 30 Nov 2026 22:11:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7144C6B05CD; Mon, 30 Nov 2026 22:11:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DCCB6B05CE; Mon, 30 Nov 2026 22:11:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1970A6B05CC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:28 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F203F1401D7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:26 +0000 (UTC)
X-FDA: 85493938572.13.FF99623
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	by imf10.hostedemail.com (Postfix) with ESMTP id C048EC000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:24 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mAp8jQHM;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094685;
	b=Ao/PwMsdWwJ68l5zIy0eSQQ1gYhqH3EIzfnhcsMi6M0NSOPd0I9Z/a44ERwov/9a7wJhE/
	KVVIxw2GDZvEtwqY66Dz8R7QIQY590FH5fVFwkPTI6rEYGLUbtXQ/evBliLGa2X76ILwO2
	bq3vk+IENFk6CSUQHMrpzdytf8A5/34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yxEwZdhbv0VKXs4H7g8hD7T8wW67TVECExINbNLE2sI=;
	b=ogptN4WcR5/ib9BH7+KIxo2i3lCiCip9/9FtnONSQ4x9F1KIFPiOaJrIEMLYR5rzVHXhNP
	P7FLSuOYVsrRjFqVfzV98vFCxX0k7D0QgVbJyvdz6p/W8FHzznPLCwWfeESMYCAdDMR3rr
	kOHgIZQK5ccKyc+Bp54WITLxADU8QmQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mAp8jQHM;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=h3jUCJdlFClnuVzDvuPd0JI3H5Gl7Ryj/Rj4Thapa58=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796094682; v=1; x=1796699482;
 b=mAp8jQHMNHVnYTuDh/ngDvVp0yJvuiaomi83LHRzXOimK3T4hIBK1dMnZ8Y9atFIR5Ep8arx
 MRD/llLIEppAAjTsPKOqPCOQ1LHE5F5mHDGrcS6DXtDjZlk7+obUXtIb30TYJ9hSXWzanqdRDHf
 3Z83TIQps9u/MRqzYguHAgUE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0652a69ef3e09177;
	Tue, 01 Dec 2026 03:11:22 +0000
X-Mizu-Trace-ID: 0652a69ef3e09177
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/6] mm/hugetlb_vmemmap: fold vmemmap_should_optimize()
 into its callers
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261201025153.90343-1-lance.yang@linux.dev>
Date: Tue, 1 Dec 2026 11:11:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 songmuchun@bytedance.com,
 osalvador@suse.de,
 rppt@kernel.org,
 david@kernel.org,
 akpm@linux-foundation.org,
 qi.zheng@linux.dev,
 linux-mm@kvack.org
Content-Transfer-Encoding: 7bit
Message-Id: <D68A7FC9-68FD-4592-AE9A-B002532954BC@linux.dev>
References: <20261124110530.3004071-3-songmuchun@bytedance.com>
 <20261201025153.90343-1-lance.yang@linux.dev>
To: Lance Yang <lance.yang@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C048EC000D
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: pzaofuh76q4pdmfgnr8ptgtwnor6u5dr
X-HE-Tag: 1796094684-346513
X-HE-Meta: U2FsdGVkX1+En+cvVcJv9fWfLuU2IV4p8UP6/kpMDVu+jQQ5H5dEyxMy57e8EeoXz56ZevMkBZlOut33vN4v7sdK8Yg57GunLOzrjZktpqcqmEmLfcp48r3zKV0VXMy3noKErr0Zt2ouLw/eUJQ7MY+KyCCTtNSplJDnSRnAfSMg7igvti5UJjp09tCPTXwXhOON/3YcaYRXAn7wti/N7IkBnVrvxEyKcxM3seHUZzL6TufpzwhsRR945rKULcl2uYVd2LBjtsKvIt1Oeff0qPlntKvLsetMcTDUshezjXUKaLEUa2zbIMYj43156Eb99aKEhSyz8jh1JZnpWftqqEcb7HjYUfG457j1fh2JTEK4mVuIenudHLmVmRvxVvI/PDvrqtM9SD+iGZtQh/mjRBmUdR93fMeNrSESqBNWM8FjcnOj65o/CHBxj5YwJ+eEdm2ILb8eBwI/DE6xfNs25x0jZVTZSvaGvuPg9XKAjrzo2eIMaLrux2YqbRldJtX2aHAZoxhb5nJgIL0GQzLDHLgxPizJMj36n8Zn+UMAYSE7P7QJjWJgDKTzh9d79F7FWC0NiKudhLZQaGTRtuPYlBfh3VYWfL8MzR84ta9lYLIuNjBff9aYo2QfQTyQ3XDkQ+cTulKO2QJ3dMjo5fdG1YUV2cOtOne7a4sDS16NNQ0PcBO65a52F+4eB3X75pHjsAGxdorpNj3YyZMBIgAHvS1qAudf2zxo2SrvKgoLVMcGTFLGROYZ5kpx/l+wgqkVhx9RMucL7gbK90NOarUQOE6ZdLh30IQI1KkkzuZMeM/h1PaS0GpqyM8HF/68zjeB6h7xJJSuAGehjpF2NfFSQhLwU79f+3jVs+HOWIniWIa48k/NBGoTm0wH/nW3p4T2keVorUubO2tuA96YyuMf+FuIDzA8eYCAOgnkCKd+vKlbmLVuCIR9WCSXhsvRFECfdTpqLXudmF5xxuxQ3VP
 x9ZSA4rf
 qGs7Uv0VD2tYM3i4CcX7l9XYyFfzVIhk5JE/f2XcrjVYfyZ8E2H2thoBrTtl+XBO9Yh15kEMEHrRBlYTeXDkhXqB8XmMcHJ+NT8Esq66u2UicRkBUkUbmT0L+C0wETh/I5fHTF3w8erHTPWROdhNXXUqMu/ZUnDAb27Fr+DF2qyGZB8y7kTJ26IPUkVk1UHcImog+uq65PZVsYpS65raf07Bv7N/UddS8Hu1dzhUcWP3Gu8VPhsdN5XglxgnPe+8BKN2OP98gRF5Y+2VnlvNHSML+g3y4oAcbzsM7WxKqmMLTOOY3LnND/H0GilhRZsW3XYgH7d+imaNzTZoctBItY0BwVekK0iZ2kHBP7dhi91ugmTe8dc1yJ/hS5blKTuGeq5KHCgQdPqWyN3xBSrC956MBGbayRAv/zyoFrXQnRrV/xr1oJ2zJNBnIh3Z/XrJmeaThLkk6n7lbaSYBLDp2XSN/dZ7sA3iUktZY+SN1MTrNVGBKY22PbSDIlgFr1EK0ouP5ayvV+XviArA2UsBxtALtFiczqh/psYx9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 1, 2026, at 10:51, Lance Yang <lance.yang@linux.dev> wrote:
> 
> 
> On Tue, Nov 24, 2026 at 07:05:26PM +0800, Muchun Song wrote:
>> vmemmap_should_optimize_folio() combines the global HVO policy,
>> per-hstate eligibility, and the already-optimized state. The latter two
>> do not need to gate the normal flow: generic folio and section helpers
>> check order eligibility, while optimization entry points only receive
>> freshly initialized folios. Thus, only the global enable policy must be
>> checked at every entry point.
>> 
>> Fold the global enable check into each caller. Retain the per-hstate
>> check in hugetlb_vmemmap_optimize_folios() only as an optimization, so
>> an ineligible hstate is rejected before iterating the entire folio
>> list.
> 
> Nit: could you mention that the batch now reads the sysctl only once,
> at entry? It used to check it for each folio in both passes :)

Yeah, it's a very little improvement.

> 
>> 
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
> 
> LGTM, feel free to add:
> 
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.


