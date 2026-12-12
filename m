Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E219606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGhuP0LD
Received: by kanga.kvack.org (Postfix)
	id 1EA1C6B05B4; Sat, 12 Dec 2026 02:06:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C14C6B05B5; Sat, 12 Dec 2026 02:06:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FFC36B05B6; Sat, 12 Dec 2026 02:06:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E00876B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:06:10 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 72C551C46A2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:06:10 +0000 (UTC)
X-FDA: 85534446900.19.AA3240B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 9182C40006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:06:08 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=OGhuP0LD;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf27.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797059168;
	b=FhmszJPXxz/WJPssgCLSD7cc60Do8CCImYsbJzkz5iGxI/LGtup/kJvMbVYd1GvPndZoq7
	AE4mW8xAkbDnkNnjiWZtpvdFbYwfOO9pyN+NBNZpaTvBvGJwxsnwIUXxNjZyPQMjhWWPZN
	ydyJN5M0NFdMCsGB3BA0ViKChbgX1TU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797059168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W2VZnmecB52FBXuUaCVNC7os4WlZ0sZnSafqls8g2fc=;
	b=yh1ApzEffeDWGpyKN5SWSKqPB/BFLdxafNUKkUV2TWQ2AoT9Z9H1IjTghec6sFfI1+zJf4
	JkWoFYPLUOASLIoSpv1qWN3MRIjWVqJj3YxA6cXufo5IhCHgGKMQCurpgoMqo3wZ/Cn0Ee
	H4g/6PdbZvDUvUQ1RCrJxCPwTpl9N2U=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=OGhuP0LD;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf27.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B702C60D3D;
	Sat, 12 Dec 2026 07:06:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8C91F01566;
	Sat, 12 Dec 2026 07:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797059167;
	bh=W2VZnmecB52FBXuUaCVNC7os4WlZ0sZnSafqls8g2fc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OGhuP0LDEVf/bZoHvGKrkvsKQJbWvab85WQM6Kwdtaxe/SvlLR3Y8SbBssCO4Hm3/
	 PxbJKnIS0p1Zk0fh/ua6Z3yphRAeGvCq/Z4vv8y1ZPX3Rr2GRUuNrqOB5FuIdB9eTE
	 4EMXvTCf/wgEpA0RDll8a3W/7pYSmVL/jHbOz1yc=
Date: Sat, 12 Dec 2026 07:44:29 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>, Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-mm@kvack.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] rust_binder: charge allocated pages to memcg
Message-ID: <2026121206-helmet-uncrushed-fb78@gregkh>
References: <20261016-binder-memcg-v1-0-d659b8ae088b@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261016-binder-memcg-v1-0-d659b8ae088b@google.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: adgr36hmdodgjtsysypn63wjod9xdqe1
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9182C40006
X-HE-Tag: 1797059168-277684
X-HE-Meta: U2FsdGVkX19e5t9gcOrkkpcbIcHElL6TqAwwOinCgQFxA7FLEYk8i0bomXf5Jg+sRfAITr5vCY8NWhGH+XiMxS6xPAc4di6oiW6VhG+UlOa6Q/dA7Erj7cUF+YuSGPgiYzlpYdHG/et9tVUSJXabdJMNNWTq75yEv6Yx48uhjio98WaXkEJV0k37jyGyAXiaOTn3UoMtqs7im4S+VL7H7ELB192iJ3aI7n60TlS7DyqzR5wi3Ay8uIXIdexY+kRJgaus7uP0BPxaeQ72Z/vuQkxtAc/x9slATg1asPp6fPoZ57DFkDvwnM9onb14UY8CeRb/y3bUe89u7Zfn/Pv8lPe2jzwa42Q0XhqLkXQi9NXS+NIoze81DRLRKn/1tMXwjp2AyFjQjtl1T9kjaiaZkFjmyLBXwMnMfrUAN946ctZQB4Zt96/npo74B4UJRO4rx68PsQF9ygCis785Im5F0hQNfas5/XmAawfvlD1bjoOjwts94SariDtWCSHqy7AM6TjF7g21xiEjOUA/+jOLpBhNf2hZkVgH2EdsfvLHUR4uKwCxOPLoYOjYQfRCN3UXX7b0WQNo+Mwg4mCb6ckKrHxnOWRXbiWfLL95LF+vRkAYzGvEOgomwQjH98bfMpgzG+CHf5aMIBglND6ofnIeWIWd6/u+0ghsYC89L8olnO3ru9yDQENZn+Z3pYhR3OynRi/xps/W0v8zFKp2PgtpsUoHUVgUZYnb9vW7PAnwFBdLcx+nK7u3TLotRWv7inPhwB93up75WzSEL1BzwOJ+IJPtozc5TCpnnFJhzPjDyO674xdWQr5yKPwitovHonhRt6aonUo/LAUS6vLCYVwuUmGjXpBIU4tnq9Nqo810s1pVINRRbxqbsuFA8RccTgTZneEWcjNhLsdSHa2f7foOA4WSLw4sB0sYAeABXr536zg10edY+ZVAirZlvoT0E+YGlkYiu2cQ/Ce8hBe1MwS
 ZuWFvvCi
 3EXoImk9WEhT3wVtliQlI9GSUuPZGq/s4+yNkpDeBSJTOV/QYbwTxmX3hsu6EVXJxi8BOo0RRiI0mO/BAmIQTR2c54GN7BdqNF7WfqGL3gwdZYNS6pKnfyPfWxvctoqFADCKu3recEHCxmyJwQ93QJ1MnpEu/ECDyNJzg9ejL0/6/bqCHQd7IWBeN7IGUutJY6fba1ahmokK6dnShN7mG+vsav8vyvlQZ9qjyRt4Z9qATe1adjT3QVBbMJ46Wr71kO9CrvfRncDeuneRQG2kg8/lTVtCpF30/2vhW5Iu04S8tYcubtMIdx1VlkwRFvYUvmqD5coIcb2v34BROkXyqWLjG/k5fRT/pf9eR5FgtJ7kICsrs2Qdv7+rmzJlDC1sJxkFJkc9i/RdOb3uFjwT4YIq6FvmETQEsJmxDkpLN5Z6TIxapI4LH8+NX4FJiqo5TnglM9T6UPNT63lN0o8lwdGdFwiPadvBr2+O3+fUNERGqwS2GXQZb3lRAvPlLEyWMHVQ0HaE7Gp6XtvA1T6WpVJ2yul14Z0Q4fScq2R1ftZ/SjqLaD+pAS4tvcPagZ9avfI4Usi6KL/nEvrpf3K4pNlHTUHoanvZ6LRdGqCyER97QCYhF3kprvSlung==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 16, 2026 at 01:30:15PM +0000, Alice Ryhl wrote:
> Pages allocated by the Rust Binder driver and mapped into a process's
> VMA are currently not accounted to any memory cgroup. Add
> `Page::alloc_page_memcg()` (using `put_page()` on drop so folios are
> uncharged when freed), and use it to charge newly allocated binder pages
> to the target process's `mm_struct`.
> 
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
> Alice Ryhl (2):
>       rust: page: add Page::alloc_page_memcg()
>       rust_binder: charge allocated pages to memcg

What's the status of this, can I take it through the char-misc tree, or
does it go through some other way?

thanks,

greg k-h

