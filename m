Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F2EB606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZYmiCnh
Received: by kanga.kvack.org (Postfix)
	id 360126B05B2; Sun, 13 Dec 2026 10:37:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3380B6B05B3; Sun, 13 Dec 2026 10:37:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 250C76B05B4; Sun, 13 Dec 2026 10:37:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B7C1A6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:37:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 53CA4160DDF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:37:32 +0000 (UTC)
X-FDA: 85539364344.24.A2D8893
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8066C1C000A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:37:30 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bZYmiCnh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797176250;
	b=UMEK/uC5HcWGiFV3th/Mlta9Fo50L6sH4OOODUWa3OaF9ZTcHH0dzzW7e0Bqq5QoNP9RNI
	zqO3Q5CKj8bQDBNslJBwiKz7a0/ZMY56WiUySZndsHxy86Kd+cu1q4Tnk5wlEgwhAfHPBy
	AEDtB6eUm0U8yd2JaY0qFNoe5Ep34wU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797176250;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XkzZ0D2QwAIqL+04XYkN7xzFL7hGB/qosDvdEpwN9GM=;
	b=JmZIH/oPh6yZdb8CPD/SFtUjpSEovOuezK5UtFkYS83+JrzRq/e148/jDqmQ6TO30b+0UE
	HZ3CDaMZyQXG/inSZk8TYIi95ST9QS/bw+P3eBcwVyrbtQMjn3U2mUEQzLsqAMoPrNWSIU
	etk4v0CAbfHwWEr5A9zkUJhHcq4Xf7E=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bZYmiCnh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B386B41444;
	Sun, 13 Dec 2026 15:37:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707281F01562;
	Sun, 13 Dec 2026 15:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176249;
	bh=XkzZ0D2QwAIqL+04XYkN7xzFL7hGB/qosDvdEpwN9GM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bZYmiCnhRb7EcE6dN5kBgAGYJozk07euEW3vxGcH6lk9qrC3WmDP4mFn9b8EEc3Qy
	 sjBI9G+iv1qt7wt4qy+RTz4015GK+sCF7N/kWLBcAuDIxZpDUxaZuam9oIUOGLTfcd
	 qVWOcxw116QEIj6lJ04RbsUgVEonEkVPuQXONoYw2qASHhcfancGVwwj5Wnz2Q8Fns
	 xhUhGpFeZWALKRrZnLpDHp6I2C/jqvT972Ubo01krWQfRxUKtNFu0vndJrKEtbU2f+
	 qe6bz1P65IUyWOTQhBKkIxEyRj3gnk0jupe3legeMeKQ/v8hCNhiRIPYRhLCYv8WTb
	 Yx3z7LAfAbt6Q==
Message-ID: <8ce2ae8e-bbdd-49a1-9fb7-0bfa1c3f21b8@kernel.org>
Date: Sun, 13 Dec 2026 16:37:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] slab updates for 7.5
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: kernel-team@meta.com, Vlastimil Babka <vbabka@kernel.org>,
 Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Breno Leitao <leitao@debian.org>, Chris Mason <mason@kernel.org>,
 Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
 Nickolai Zeldovich <nickolai@csail.mit.edu>,
 Puranjay Mohan <puranjay@kernel.org>, Sang-Heon Jeon
 <ekffu200098@gmail.com>, Tiezhu Yang <yangtiezhu@loongson.cn>,
 Xuewen Wang <wangxuewen@kylinos.cn>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261213012939.124500-1-harry@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261213012939.124500-1-harry@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8066C1C000A
X-Stat-Signature: foo43mmj9djzyuyngafyabeek5tq8tus
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797176250-429878
X-HE-Meta: U2FsdGVkX18eS4ibmdhZc+rVkRZLQyYr0PHCWlp2HLSnbeJQPINxijXtN6QFktgzfLuIZASk3yjPtOxGLOsQxQxpJ+kvFlCeVdC7TksugbOg5HDeTAWAGWS22k/ozko3enmmPq7BXoSUZTyez7ASCgJP3rGO9flqtSMRLJ757Z2Nm888VNOTAZxoG4B4PLHw2Mfxo74NBn/I8JyQlygPHlsyr7+XBbRZIznO8pY1TK56gMHKrWZgAMNwenkZHhFATpuMqTlN/T3aialsXEY32GnWK15z6zCeDZIKL4H+BsadRUTmQSaINZ4TWZVBvik4t1F+7GtJ+2CP8eLZMnBrm3A7+/dbDRDOpwBknMNRAcqq6qzJjAZ/Dl4oKkG8Zz8JT3ytp4XyvtvBMGq21fnfpthBg7GxSSDJOaO4EN9Q9ANcJuR5T8suWhemjliqYr5hd6y67Rx7dC1Vexwd4hQO4e5baI0v4xLX1HvxprrPl7DsXWQBiJArvtk/47PlW1esiEZG5H7LJYE/DBYrFPteHa+lXg/E1yQ7qNprmVUA3LJzkMhE2hPs/7RsQbTbt2Rl5q+FMhNXGbTQR2PKumQcFdmdgix+8iuBtLc07n9st3RuDMg4PXw/Cg+05v7+SSChtx+z/tcS2oop4UQfXNAtnQRuDtj2lmvpHzOi6pkbDqw/jYRBzN05jmCR5yTP0x7l7XgZqVXXLPISkgl+3RclRcg0laYXV5X5xc4+2iUrn6kvaog6DPT1slOlqu1TkUzxYqiGt3LigCIuF1Yl1Q6S0JvjszBIt7wwMZVg3n6UluFNqJgJBMjNA9RfxyiE8qDI/kG+2XpyOMzhIyMj1RtnjiyU8poWY7UWzGJoZmuYlm0gJR1zhGGY6d1CWWzkkoOePhS+1G6yIsLrj46q2wVwjarmvsYpCRGNJS/UNuTOhbA/oLVBo/PpYfBE3gBVhzNaC7kgMCmM7eiHNiWoGSs
 5YNhCKZ8
 qf3SxJkEDMMoBSccGMVYSwIxdu6RhXsFT0GggmIQT6jYiYvhbo31n2YnanVnrJKNeeuZxTmZnP30nduFB2dF6FGU3rdOsTbP4iBM3SOY4AmJ8Wz2dCSew3VFiDZWxx1hlOUEcuFHtlMOUG8W5spYHnJ+flMJN+U71ShacQcSReYZfAEJdgxDuLxv3veK+bAK9KxY8eAuoiQNwNrrthRN2kl+1uCTZWCwZnxaHql1ImcwtpRgagAGs84yZshTtkOlcs4u0vBC91MsqHKUIGZbws7On9OCTdnDOhAt7reJ2EiHiF1du2B2RMUFAPk7Zo7y6+D6GVR4YtN0rRn55cVB7TsIdr1Fm5c1FDF6TYkITe67CVClUijpv36aNJdsospJPC/GtRrZb3aOIMaFg4xY8cVO7I3oL82gi+wtf/hC1l2YcRQB7/XHuf2UswBkuOBjyKMafuQmn2usU7rbibqtnBXCa67BszoChCaa0wHqaCT3kK4TLYqdd7c7G1GsjfQXPlj1JzoHk1geO5mmFMzLGNlrIJUyXRvvzlzLQDHIKRUqflzu4IlU55Z13RKq6B/GGIB4ZXN5KqUoTBo4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 02:29, Harry Yoo (Meta) wrote:
> Note that the kmalloc_nolock topic branch is based on d866d5bafc5e to
> avoid a conflict with e212c463eee9 ("mm/kasan: detect double-free
> involving kfree_rcu_sheaf()").
> 
> Thanks,
> Harry

Thanks, pulled ... let's see how this goes :)

-- 
Cheers,

David

