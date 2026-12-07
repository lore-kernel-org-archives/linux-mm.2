Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98C11606A699
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F874dO1l
Received: by kanga.kvack.org (Postfix)
	id A46416B05BB; Mon,  7 Dec 2026 04:31:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D01A6B05BC; Mon,  7 Dec 2026 04:31:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 870AA6B05BD; Mon,  7 Dec 2026 04:31:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4BD6C6B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:31:49 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C1CD4120937
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:31:48 +0000 (UTC)
X-FDA: 85516669896.05.629E5B4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0EACB80012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:31:46 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F874dO1l;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796635907;
	b=Qd5AcDx6r82uI26ky3EwwczX6VDGh5oMmro4ey70B+V7faL4rHh7DjEd1zW4lV6GyVzqR7
	nKCBIcsG2tzvizg8u7Y6AopEYEJSnK/jvzLVOx+Gz8FHGDR/51U7mvfyv4pi140sRW/Tyg
	Ok6chd7Ln6+tYLL+Pl+v65aLVeBZ890=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796635907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NIcMBJSPcKMR6+ae0pq8HX5hQUIV5+ORYxIHa0XnNdc=;
	b=eBbsXc0kq3qGSWSamI5JOTviVjRMbzE3zaldZAyvjBRMQxBE0fkGXpfL7MmT38HUauMqbF
	uy0GfAcGfMmVsrQY+QPYbh9EKkwj16ln9nklcbtZpPfA6wUL5vW3kkV7XifWNoNIQrOluH
	0M3DJe2raRq0AklE663fur96NeeaII4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F874dO1l;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B8B360112;
	Mon,  7 Dec 2026 09:31:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222411F00936;
	Mon,  7 Dec 2026 09:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635905;
	bh=NIcMBJSPcKMR6+ae0pq8HX5hQUIV5+ORYxIHa0XnNdc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F874dO1lGgEXyodq0B70b/deCNdIsGThF5u5mFBqT/B5W5GLGlPiA8N+8pupTIqO+
	 /cojetoM7VW/Gc4Ex1dRLl98Shs0wafhHmAj5TbgAL4Ahytd/bHfljx3v9Ki2PRuKJ
	 MsooCPwtzwsJr77qqCpqwKLeoxTblj4p487q+cmTfwLnAQ0RbimM9P5T7yGXH3CDSL
	 UzVXMoLkx2sbffiQ4LiWCmGPNr/WzYZ5nbY7Kp2J1iRdxcrMRNHfTfAmMmnNNakNL5
	 4aC+XB9k5TFB8omD9dTiL65jmbky0b0mVQA9mhoeqXEIzGSAREgzYJbOrOAIdbP+nk
	 FNY8zNeM/MDyw==
Message-ID: <410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org>
Date: Mon, 7 Dec 2026 10:31:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v22 0/6] rust: page: add page kinds
To: Andreas Hindborg <a.hindborg@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Wilcox <willy@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Mike Rapoport <rppt@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Danilo Krummrich <dakr@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 =?UTF-8?Q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
 Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>,
 Carlos Llamas <cmllamas@google.com>, Igor B <igor.b@beldev.am>,
 Vitaly Wool <vitaly.wool@konsulko.se>, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261118-page-ownable-v22-0-d63ff73f4075@kernel.org>
 <37B6D4A8-288E-40E8-9214-EDABBFE49C39@nvidia.com>
 <871p8iue5y.fsf@t14s.mail-host-address-is-not-set>
 <3C3421E5-5B7D-42B8-ABD2-185375693D7A@nvidia.com>
 <87se0vu2ul.fsf@t14s.mail-host-address-is-not-set>
 <C1137621-6CF4-4C52-A40A-C2875D37EC6F@nvidia.com>
 <874id3vqd4.fsf@t14s.mail-host-address-is-not-set>
 <513DF0BA-DC37-4A90-ADD7-9FCCCFC00623@nvidia.com>
 <87h5gxs2yh.fsf@t14s.mail-host-address-is-not-set>
 <879166BB-179A-412E-99C9-A3570DFA6890@nvidia.com>
 <875wx96uwq.fsf@t14s.mail-host-address-is-not-set>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <875wx96uwq.fsf@t14s.mail-host-address-is-not-set>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0EACB80012
X-Rspamd-Server: rspam03
X-Stat-Signature: 445dheuwxu36f8gnomw8xf7g4jukkm79
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796635906-596460
X-HE-Meta: U2FsdGVkX18nqZND6k7ZGDN8kLGe+7GZBoFs355v1lBV+tu40yQqMT4PyaMKhvUC1MTu0Aia2VqpCX4H9LwbsAxrWHT1JlRNiJ3ycuGuRJ+DRWR7iG4Mz7Vmi2N2+5DQQ+XHZOwUmOQIwbr/8ZnSf4nM8pU8jgElYNlxkZugQ9tAkwTzW/H21ocRoRfIybkwLlAjM7pewl3jmxy/ye/sZv6Pgo9AGvuixHeDOMSsaTxCnSGssQgUjdvYimxbK3ZfjSt040y+bQKGpj8UiAt60ocQyjdMIxvHHHJCNcoAgH3oS7qvO+39sFl33BsxqWJufGCB6+DhFTFb6b3xNXmeByMPN0xukPCiYTRqUmUHGxV+RTyB3M8kJ4ZmSVLHxn0he6Sv4XRxTsm8L3JhcOnPYCJsHNVtOoyW4+Pk1p/FrynDKd2xeYwdEOvmAkVxc0KucUaPCXBNa1J288CGn9Rj9Pe/FBQB+YC6VXctjCJW0EFbmqZ69chuo22eDfIC/5JoTNTacfj7c7vI+SyKVLrWLB1HVzeP7N4oj8/NL/TZsEN8WC4XsuwUsDvvRu1BkvB7m+grW/svRXxT8MuIC6ixk9AtbkKUxWU36t4f89dSb8sOYTqH0wd2ZgAUvxLXeS8GRAnLpwwcxtuOqRTKLlkz95N9tFE/0X6hZDowvkVe+5mafrjwNCJYcwsyn4n0wOdhrN/SugtwiIriBcsMAhpumPgklkJkZ1BBP9YwEqEBOE0T7NkvDPRVRSepdLynDfMLtZKYRtWTXnbBnfZFNpqpsLhInEcIbKtIr16Q22eDkmxJz9AKGGgxFrwqf0NXvDJILOjnNGm+rw3Nxai3wxePlOl2hLu1Wfse/LT5ahI7E/MFoolNr9Rf4sVMwqRJNa5WbavSeO/xRNPioe04QYL9yIVHNDdCetRzgjLNNN/0BkWQzzisQEzxhvfuM8Vc0UcOW8ZnIvcCQD0mx43Ewn1
 HI3QQdqf
 TqWietLTQO3CsAm3UgR4draQgT4lGH/lVZFRt5QPdZwbBNf4h3eJmal2jkiYMonhrNDDh7EcPZ9N+wlQEppONPFCzEVuXLphYSdsQUmszGsqAxX/BZETGWf89zYfp06AiV4xBVxpNg2Ee2dFTdeaAgpP6Lwg7oTgn+6pbWYaUIjgy4GvJ9DSmwh+vWuhvtqwXBFJDi86wy+NtOHupLjbGV2QpXXqxMrAwDoTjUot6HsZmNLjO42Pkcz5aoF4/46qPetyA+Uf6a2RyTop18UeB1qroF98FEtDc08Xapx5ZUcZaAv11G75TvCz4kPdqmSZsIL82vVUNI4J8V4PLLUWC2EZjxPUJ6AKgnJkE7Kzzu3hHRblUUUwh/lvh8R107DYpME3t/maZWzraHwOO7vscEM3//fATWtk0VZpSZEFprZdbyzw3yfHQTeZMY9ng/xGBRJ/lbM621ltk0PEYC8fmqTAFsZtGPBdYdssrLuFCltWlFwJ2cWSdEiF/0U0rEQa/1es0cNT1qI4cqnMAjcF+RckZXN3z8Bf2kBxEHdh21Nx1wjMvPI2WNpQ1LxTIEshZTW9IqCNcZqLBhFXWaXmpkchnTCbWJOq3tUMj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 14:24, Andreas Hindborg wrote:
> Zi Yan <ziy@nvidia.com> writes:
> 
> <cut>
> 
>>>
>>> If this is the wrong approach, I can just as well use the refcounted
>>> page underneath. I picked the frozen one because of Willy's suggestion
>>> on an earlier version of this series.
>>>
>>
>> I talked to willy and David in today’s THP cabal meeting about this.
>> The consensus is that in the memdesc world, refcount should be only
>> used by userspace memory like anon folio and pagecache folio and
>> other kernel and driver allocations do not need it, unless there
>> is something special. But we are not there yet.
>>
>> To get to the memdesc world, we need to understand why drivers want
>> to use alloc_pages() instead of kmalloc(). kmalloc() can return
>> up to MAX_PAGE_ORDER memory, the same as alloc_pages(). And why
>> Rust chooses Page as a data access abstraction? Maybe we should
>> discuss this in LSFMM.
> 
> The concrete reason for rnull to use page allocation rather than kmalloc
> and friends, is that this is what C null_blk does. rnull is a reference
> Rust implementation of null_blk, meant to facilitate an apples to apples
> comparison between the same functionality implemented in two different
> languages. If we use backing memory allocated via a different allocator,
> the comparison becomes less useful.

We don't want people to work on raw pages, especially not in new driver code.

At some point pages will stop having a refcount and other fields. Anybody that
needs metadata assigned to a page frame then needs to use a proper memdesc
(folio, ptdesc etc).

We'll have plenty of stuff to do to clean up all the C side of things already,
we certainly don't want to clean up the rust side as well "just because C also
did it".

-- 
Cheers,

David

