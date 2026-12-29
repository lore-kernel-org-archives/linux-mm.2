Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DE55606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 17:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qWvkvgzY
Received: by kanga.kvack.org (Postfix)
	id 5F7FA6B05B2; Tue, 29 Dec 2026 12:22:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A8F96B05B3; Tue, 29 Dec 2026 12:22:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 497786B05B4; Tue, 29 Dec 2026 12:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 164FD6B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:22:03 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 791E2120A09
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:22:02 +0000 (UTC)
X-FDA: 85597688484.13.6303435
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf31.hostedemail.com (Postfix) with ESMTP id 78BC12000F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:22:00 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=qWvkvgzY;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798564920;
	b=DrHNLpyJztp3bMYfItLMXhryTu3hPZ4iaNRao3S7SGgpIuRV0i9+xdZyF4WYvoI3695zWU
	VzzZkGkrrKXjS4EVhs1MsnLLKuzigIwLwy+ZpG7JqFDf5ffFyoLQZSQFXhiYnDmUXDf8QI
	s3B3jjE2ZSrqJdRc2pws1ckcqZulMwg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798564920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hnn9qms8pl7G+6k0mFOTyAG36KaT8Kv4EM2ct4Ap11Q=;
	b=HZ3OGyayl6781NuqvKna4CONURQ+bzliBUYA7bp1ZA1OyU8TB1U8G9ki91eUR26Yxr7DYa
	5mcgZW9Npyf8zSrVXJxvkbQ3InSkfUt+T0MyLr07zItoQ42ijRVy6JJ8afCEjCgUZpfjXR
	JhjWnP+y5QGzzBhkrodq2XcmDKY7qD4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=qWvkvgzY;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so46912485e9.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798564919; x=1799169719; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hnn9qms8pl7G+6k0mFOTyAG36KaT8Kv4EM2ct4Ap11Q=;
        b=qWvkvgzY+oxJpuozDxhGOsY4gwDpnYzcM7UF0dt/4XrDyLx3kJNSGyO3SLaDodYMYX
         BrmDEZ14HFaVoc6AdN8h111B9o7JVs0HVACXz+wZCvzRIMGYufXbMM9qWK+m4Hs/5akI
         /6/5dE7IithUmCEkVwVJ5bRQUKLWexBiMxKOo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564919; x=1799169719;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hnn9qms8pl7G+6k0mFOTyAG36KaT8Kv4EM2ct4Ap11Q=;
        b=i9brN6XRcMGgcOLlvuzhKJHTGq0w5cstwRS8y6xRZWfllN/5Co5y7ZNhcxQD2pSQyu
         kWR64AXn6qXaK0p8XqTk9Ehx3/W7jijSgrjlGERTIERm5skM3ETqqCIY8nOBC8K8kKIB
         aZbVYWTH8uqHE4V+5561d4wguAGDhEHz0S3UY5OpvepPUarRt91ENaAqGKg0VDQDjkRQ
         OymEU9wWZxjCQ9CUMUwTfQ/ECKvxv4yg0E5YDBMz+VjWHw9BCbUqsxYFAwqn7CD+whCA
         wlNyusrkQJbtBIBciViqmKxdIj8MuENwSD/w+vZBDp4F0UZ+ZjEdtVGGighqrtaYEmL5
         uAJQ==
X-Forwarded-Encrypted: i=1; AL+hErFz09jMO4j3PBvR/nVwGavbYByB3KSE9movCt5tp8ZMSwjtdsF7E+rh+968aXECyZqol1BhhsZt/A==@kvack.org
X-Gm-Message-State: AB4q+uGJ9M1JLbhytTKisYHmb5dg4JaIVVQicMy5Q1QFpccNxtLW9805
	pt/mG2EhN1IAydqEoxk5TlBS+r526IgIIW7BgCMR7c3gierQ8aIYAgRfz9AKVFx7Tdc=
X-Gm-Gg: AZFdTZcl1ESLK7gulQL9IN1j47NNSdnr1K8kb1k8lv7L0TLKasKSdMaSTBANGNLx38E
	278kq7n3szO96oqWxuu+Smbx5byivwR3+bwnetwTsrjbckmDL4cfKaOrpthVXY7GKL/wggsJBME
	GlCyhg5lhcRzjZCKLq4JmAacvsYg+fpBoIjKnFmidD0Df0vNUDiplR4Bbuf4tmNYhuop6XPuFRX
	rtzEOGvOa6BBCZ9+loH078k2jZRvPPDYU6J0xtLws5HDrQJM5sXfI17kR2IMXtWW7SAX/TDh7BY
	IkRUxdh7nQblcZNQ30yWie7o27+zKBxleZp8gKII5UNYyD8/teeSACWwscMgI2tlsk76UVNwTgh
	GPHpUuvdm8NTAawM/N3HPeTweZy3vZNFrGBe6jlU/rFcnvsTUZ8eKMmTw5v4c1ylhEp9VEg/D62
	5yLULBIOx2EhIkEyuRm9opSQdEcjohGsveK3pH+eCAGgT6OroMde2rzKLmrSYv8smRTuyqn2tXN
	sn/ZdsC7hZ6+KI45ugJVpov07m/C+L0+rmNC5kNVjaxMPZzC3KDrI7IBzVngR2w66aFqcKz+FlQ
	Ede1rn6BNYlw/Gb9+jTE72Wuf25AXrylLoMfNH+RjYO0j2KxUv8NRsQk+eWXEdUDc3FWuqpqlSP
	oEjZ/nZmSEkbz9uKql70x2nNr95uWChHRUI1Du5Eh7kmBZLMM+3TOm2awkqXfN1MF2UvgEsXyMX
	AU6shLGwk0XL6inRzSJgJrtPnYwl9Z5wUP1sL0MLytcYCcciEqishTgWlA7zAVp3LYL3RDYp6fn
	GvA1mZU/2nYFq0NrxpOW3J++o71Xg==
X-Received: by 2002:a05:600c:a0b:b0:4bd:cdfe:375f with SMTP id 5b1f17b1804b1-4bdcf8b1b59mr370857835e9.21.1798564918914;
        Tue, 29 Dec 2026 09:21:58 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a02::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm726756285e9.8.2026.12.29.09.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:21:58 -0800 (PST)
Date: Tue, 29 Dec 2026 17:21:50 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azPsLquASVObKnHO@chrisdown.name>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
 <azFFY6JPXG5F35PT@chrisdown.name>
 <azPFIhbC8IyWC43v@krava>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azPFIhbC8IyWC43v@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: dyzrrgi1ohr3ih9nqekaco6b3o1g1jbt
X-Rspamd-Queue-Id: 78BC12000F
X-HE-Tag: 1798564920-436507
X-HE-Meta: U2FsdGVkX19sYRRFqhoHf/T9g7+PTlrQBdd7wLVKMP6MdThaI3psL0XyksaGDVhC/srZdyGk6bxEAzUpEJ2K9nDeV1PxxtRLsmg+Ad9rdWgqCBodT2HVr/huLu07WSg5zQgJ9ghAYdbltQkVsBdLWxP/UudD4LCgw33D1kUfdITfe8i7M5Ruatos5CQ0jSf6T9weJaANngkIax17a3W7RYYpiNeKIAC7qkqwbyti/Wa4rWx0DMQGF6OQJD91DmE3Cbq87kSJUB8WYM1m358vUfL/NtrVf0Db0Qo3Wfc1iiKaHKN+2Actkq0D5/7yGxu0l6g5m8aeXa81RMmciTPelWFQDHwkhnx4yTgT2lQV1yPsv1OMT6KCMc31kGa3e0IsezMV3EFt/cqupzB9Q05e3lf6BTim+xAyQQKpxnPTkY1tk0KlOMUns0wOqk7+JOyeYuEfqKbdRmlNULQPOMXLgc5r1T9SwikGu++NamdWxOPPB9vAbty2esQZdJddbdbXLqERY9PGGJ7YcEetzsyc4c9KNyQkh6QkFCVd45qd7xwXJa29rKN5b6rjwJDQ76k0rWtkafdz18BSGtmQxxenBwisx1IGsavkdxbr9r4Jddg0d3LYxBNQPXxEXUEIx/n88+F1zwXWWNELrFyUnmnB/sCOzaHTXYXhwUx74hE1md1IBY626jbGuBCaNg6wTqflWzxnaCAC5f/WvLPUKwn2YC5+4ALZnBst7HRV81TQydbiX/ORZ9GU69oTG2d/TId5La7oYo1E5rI2iRYiBF9/tGJgt+Bp2BmSkGFWiHE5oQ5YFBQa1gntC3S0VwlW4JTxZCCjvQrJ8OM/iuw73z4nQEhEYgp5IJvhVR8OfXVO9qNoSSyvTOPsl0Htf16KRpXh33nsTuWWcaQRUcTIpsCncdjsX80gC1c4FmHBU5vn4tpvzG4uZbtAvBZgeg6seIqomnf+TgUncN/6nvsGS+/
 o0T8JHlE
 8Cir8wQGH7AH135TznKtMSuaPnpZ58dO5f+ZkTqZfcYVVKSyCgCraUQQL7szjPWjuPrX+xQIOnriREAhx7Ap+otW0QnMdIWlYxdwkArbok9OkcVwbEOOyt381Pi2Xakc14I5RfBtsowgFTVDBPfI11c01K/TU6L+h+ZxdfoEAPzmYt5cmTAIwNYeEFSvhmEa2Pkojh3OPtGTbOReQtg7eazT/so3pczfMkguk07eBgQ2Ye7iPYj/m4K4d3y+HVylklqyg4jUEqHlZXVpUfBLGyRdUPoQGZC75JkQdAV5hMjUFiNgiO9kJlTKm2rLBfqH+iC9A/O/M3VtbtvX+n+epgKv3oS6z7AZNYpCUsLy2gy2qLUJ6NDtMVltfkZzehOyKO8JwMJPdru6G93glTTOxdUnSWPDYaV+5VO8E8Au1uyNPrhaTVl1qLmk1rbiMRoiqOKqivKD/3+xEzCUyIaaghs0PNh0Q35lyWm30DsogxLkklAGCAc0PV1A12x6vSEnYl3S0rhzTzMlsbAHSFLFZjJcvg0yrJtmRg8kr/Op7LQIs/i//j/QsP7WkDML7pdeoesd3hJsKEA7Xap1IpG9yRUYC/Qa7sK3NN+RP4S3C/WS6rz+zOhFZnR4KqT46b3LE7nX+eXEaLw7bisS5XDNFlo70vm2mRXRjciXXixRr3Ux09s2if7kgeErfczKanpfnIyqv/oRqHHIcJ30gqZE27bnarDZDnvT1BK7EbtABs0o/UthU8sowPgNlyecjaj1TB/CjBpp+L/P+4y9Yoy2bP/qCudT42AzvE9X5+hnPl9ez3p3mc1dE0Y4WZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiri,

Jiri Olsa writes:
>data is written through the file before it's mapped, so the
>process never has writable view of it, there's no rwx mapping
>and no rw- to r-x change, so it works with PR_SET_MDWE

Thanks, this looks much better to me. A couple of suggestions:

- kernel_write() applies the target's RLIMIT_FSIZE, so if that's 0 (eg. in
  sshd's sandbox) the process gets killed by SIGXFSZ. Setting i_size and
  then filling the file with shmem_read_folio() avoids that.
- memfd_alloc_file() doesn't check vm.memfd_noexec, you can pass just
  MFD_NOEXEC_SEAL instead, since one can still map that r-x.

>it can't touch existing mappings

Are you sure?

It looks like bpf_user_munmap() still can, at least, I don't see any reason
why it couldn't.

>it uses memfd_alloc_file/memfd_add_seals, which so far only
>memfd_luo uses, I'm not sure that's ok

I think so, but I've copied in Hugh and Baolin in case they or David would
prefer something else.

Thanks!

Chris

