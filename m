Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5ACA2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UAxDfI7U
Received: by kanga.kvack.org (Postfix)
	id 5B1AB6B05B9; Wed, 30 Dec 2026 10:59:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58F236B05BA; Wed, 30 Dec 2026 10:59:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A0D76B05BB; Wed, 30 Dec 2026 10:59:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EDF06B05B9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:59:37 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8FDEF80C21
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:59:36 +0000 (UTC)
X-FDA: 85601109552.08.7263F05
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf16.hostedemail.com (Postfix) with ESMTP id 62520180007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:59:34 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=UAxDfI7U;
	spf=pass (imf16.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798646374;
	b=468K6VYtA6BFmBjlhANsHYcJemg4cI0XQJ97AtzHKpnGhHJGjgfx+MdTdySJTDuO/gGpcI
	8XKs7vEao62o9VDnQWPYXYcqOoHb2z8moxUnXnvb7bdj/nJG7hEniOyoUQHP9YVMFt2/yt
	ceakiJg/BvI698iD6tB4SN00wIClTms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798646374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3oeq2rBJanbxajsHDAmNVB5EjIZanLe2ajiY1XeSaMo=;
	b=OsYUMx+KbtE5LXFzsvDGYLTSUSG/caw0WJYMiTTTh8gAZQzGtDcdG4UYrHhZsMuIueI6WL
	rJZmXJQQu1V05bvv1P9WiZORIMqpAdTgL0Tb7k2JUWC3bkAz88C4boCVjqgRWkJ6y/EAKl
	jyw5vtfybvLU3HeOSTkQCQzaWR1ez18=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=UAxDfI7U;
	spf=pass (imf16.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so51079085e9.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798646373; x=1799251173; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3oeq2rBJanbxajsHDAmNVB5EjIZanLe2ajiY1XeSaMo=;
        b=UAxDfI7U6z7vrJq+f5K3qW6FIKrw+uBLQ/MtUITb8rxs290HmEBX98cXBle2LKxwPT
         QcnJMxKc5AFH3aGL/1I3+Pj/qh/aq4tSBt74XA2fPJq/9F6WrC6nR1wfqpWfQAmQ8729
         frSjPP/Vvm85C8V2lQORS9fR7aubsyG8f/zhk1h1Vmk3tXMynZ7V+MhmFBSbD1w+MDb7
         UUoJxj/Z+PX5C2VzS7KYqLJUxnspGDA9fL629B8WIEWIKQEtMBKL0gnZGaIawj4kfClM
         31ewh2HsYUC8fXxPbXRJBHgNf7WChWbyvTrmyc09kQg9nZMAQZ8WOajdWs0CkgC7xLG8
         7g/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646373; x=1799251173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3oeq2rBJanbxajsHDAmNVB5EjIZanLe2ajiY1XeSaMo=;
        b=2S77eDZXjpB98JDjkYGb8qVyxNxD5NbZpyXc2ZSG4ooh1kt/z7ODeZj+sZgbtWwlPF
         KYXzDPh0ciZNqKHZfmWNTogAm5zuP6/k3mjwnsuNP7Ip2q/uGoKM1BZEJiu0EN9TUCJh
         1wR8h4PRBsgoRFOMdyUUTkiIqHXiZuQlM8URDo7oJdMqEfcjm+N/lMHFhM+5gPQCjAH3
         8L6ynOjz5iEx3LK4eoPH8ooIIaeiTzuJxPYyVKlDgMfPX06SZ57y2SAa5LgkiEkpaN1V
         EVf0MlQEdf3FXFEKRofS9TJsn6DX9k5VXTqon6XfNNNdLb+F1BJRpNofJE9u3q+nv7iJ
         MwOg==
X-Forwarded-Encrypted: i=1; AL+hErEFgZZwp+jQ80X7UDZSRlj1zmZgN7F0UopkOF4wSWCPOpqn6AVBO+58xhT6j6X0WYO6//YJQNwAxw==@kvack.org
X-Gm-Message-State: AB4q+uHWcGLt+gqnHgMGZgDMEoAlWUWyjgzAFqSpnclcO+ePhRFB4oSQ
	tpvgkK+CBCJP557CmZK7b3gkSv4eGjeSzo1i023pGbKEBPFKiOjsBzk4IeAoYiT5nSw=
X-Gm-Gg: AZFdTZfI5CbOlz++u+dPItjK4yPXjz2BCphE+vAr38HhA7qzb+bJ6vtrHRLehv9stWe
	vzmIvQn67GFrUGLGBlLaK2JG4KAMV4rMJIh1vd1EiDW/ZTsgx8b3ygtRFNpFUxqhvKfmVIk+if8
	saOCA9E5xTQtOPN4yXDW6hQZyGQl2pSP193KB/HxbOCFlKt4i/mwu3PasXrPMgfoSIlsKL1u/T8
	5vcNl5U6Z2cXqr3yWiGwVFA+1usZU+SwIe9fB0son8eeCkCKOvDrNMISvOmBArZLQXugmVqFDH2
	pabg7YNWHI0cdjf+TLuqOEpD3Y317wOJ9fo5+ivmNhJBR3U+cIWQG8vUSnAMor996BKlT7FkI9U
	/e+/8kexkO6PL8U9NAHXs5MI5TTspBzN+oqVhEOZRM1jMfYJ2NfBca9FquQZ5raj1SobCKHalL6
	5P/Um8lMEMOU4Y7WZdS+Q0rls6I7QY3zTxdbvub1nc2houVC1nbVViUmebTpV5wyTcudhKroBh6
	eqo36E5w6kLhcqPwyYi+sjsX4X7LSObnFtQEU0ur1GfeUI/pALdIQY+W1JxJKnZMtjsRc4Teb+p
	sgLBE29s2AvanaQc4sTfRmya2QVPHsJ9GnnPRg5W6bpin6xyj9ocKZv6SXE1JQ==
X-Received: by 2002:a05:600c:3b82:b0:4bd:d2be:c872 with SMTP id 5b1f17b1804b1-4bdd2becc36mr466482015e9.0.1798646372978;
        Wed, 30 Dec 2026 07:59:32 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm661662485e9.2.2026.12.30.07.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:59:32 -0800 (PST)
Date: Wed, 30 Dec 2026 16:59:31 +0100
From: Michal Hocko <mhocko@suse.com>
To: Rahul Priolkar <rahul.priolkar@asu.edu>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Subject: Re: [BUG] mm/util: overcommit updates can invalidate the limit or
 strict accounting
Message-ID: <azUqYyVILOlBf3XL@tiehlicka>
References: <6b352048.e81e5506.3d33.b9d3@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b352048.e81e5506.3d33.b9d3@mx.google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 62520180007
X-Rspamd-Server: rspam03
X-Stat-Signature: e4f1ebq74rz1a995sw7knpho19s6sosa
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798646374-928847
X-HE-Meta: U2FsdGVkX18xmzaPxIUPY0vWasNQloKx11iRSMuhdXwvsKtZBq5n1/mOMvE4BBhwrAcVexB2mMtWvJYbwR/AejPPqoX0oZxf09jlaSwgU8m8ch8XQ5nWlFuZq8KSIHP/1Yf26MHi96Ba3N6E4xqOGd1+KalFss1wMcpa1IoyN23cShkziWcQ+IdnuIwW8ysLN84KmAK//pvZMGRgBzldX+yGjaIgzu1yoBETZ4DQiuHjra/XSA1wqviGgvWHRkhOt8mF/JOhYPwjXjWyJ6/bJ4U9XyyCAOGriH+G9SYPc5gZuMzSROCtaGq57UAAF0/xB34lrigN/nNKae5sSGXEz9XDUAgbKjDaFjTO3hSVURjhRfZ1NnYNHanKN1SWescvdfElAlqECSiflvcyzX8tbW320g5H4oeBi34yiggm6CnLn7R0lckzUsRG3R89HvxPjL+LOKhmDAxmevvjhaHMoukpLfVnNC0DXsJxzQDnSZpjy76M6Jo6rg920/fZ0OHvzsRPy+4ndtWwsiGJ54qOspG/TRzPY8ft4m6I/DcfK1vUMyxbXeUjhOCsjYhpWQfJ6AqlDGFLG4E9oLIJQq6AzfM8UNUJEr9sUWv6vi05DEGOOekFunWghQBXVHJ41YBNT+qWB7xuGCSfasD/kVkv4jlm0bT7hSk7aQXmh2qlyEumrs3sgmi3ZEyZnSqs6RYA60HHLq9Pldl2ExtU+4Q1oabp7ItuU11MLRztFGdqe2en0Nbors6S3eq/xSPo6C3/1SRn2vIe4vBctF2kUgJ8P2vLjZKbm9ClJH6zF8DjCg10ffZxH6WUXBumpOdrbkv5mMR0n1+jltidtdLpT4/B+QkGsNGubc7Nra3T4/wBsiTBoSfwIyrYrr03h7NtOxhuCc9IdNiATeOxfZDfLmERxg/NHJQMgre9w70yQe5QCxTPE2seeyOxRXNzjqkk95zh2CIB3TGhR1XNz3KDxR3
 Uf7lDSQK
 daolllgBXAUmfA5TzRPIRQDrU8QOAjfbL9HHJSyZ81uIbM4qGWnUKuLKFmA+H6xQAPQUCo5BrmMWDm8+EcCIgmLoyDQDMaJMsplQ2eSZ1EXPeSGLkg0PNlgVqL2ydLbKUZNjMITSyqlY+E0hUWLiTbhNXUe/fd+854cIYSrYa5T2zz3u2S2Kf9DZN+6MT8/FmGjl6bMZDukW5gP/hUpx/SXwrEML0Esu56S80K5Wza/QzIVMmks1npst11hUywEGd1vXfkoyZqomoFMEb9fXDr/wq3u1fK+Nkk0HE0uQglRym/Ke0FUntzlpa3zLVHoMEGIMXzfv29sEtDX3G3wei8c3FYDWzAkJ8qlhJQN/wVrPuP4d8kigfSaVda9rDS6rkRHHOp8k8zH9LOCg81jefo4IrXiNcirMdOTGGv2Lbv7AbenyV2WXAQIZWUzdW1arRfIGw+0EpBZNsL5K4eW6mbZ2716HZ/m7GVHsPo2xQ3ZQa9P/vjBbwBva8rF3rTikyzXkNkZbKHINOkH0V+CnBTB2QstLJig2++wqYVHSFTNe+nIg1bmMrY5SLSHky82N1Mr1bJfSGAtQjRAA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 07:16:24, Rahul Priolkar wrote:
> Hello,
> 
> We have identified two races in the VM overcommit settings. Concurrent
> writes to vm.overcommit_kbytes and vm.overcommit_ratio can leave both at
> zero, and concurrent vm.overcommit_memory updates can leave Committed_AS
> above CommitLimit in strict accounting.
> 
> Each overcommit handler stores its own value and then zeroes
> the companion, with no lock. If the two writes overlap, each
> handler can zero the value the other has just stored, leaving
> both at zero although both requested nonzero limits. Separately,
> overcommit_policy_handler() sets vm_committed_as_batch before
> storing the policy, so concurrent '2' and '0' writes can leave
> strict policy with the loose batch.
> 
>   T1: write overcommit_ratio       T2: write overcommit_kbytes
>     |                                   |
>     |-- overcommit_ratio_handler()      |
>     |   sysctl_overcommit_ratio = R     |
>     |                                   |
>     |                                   |-- overcommit_kbytes_handler()
>     |                                   |   sysctl_overcommit_kbytes = K
>     |                                   |
>     |-- sysctl_overcommit_kbytes = 0    |
>     |                                   |
>     |                                   |-- sysctl_overcommit_ratio = 0
> 
> Both limits are left at zero.

Yes, this is entirely possible as there is no explicit synchronization
between those two. I do not think we have ever considered that a problem
as this is an administrator only interface and those should know what
they are doing. A simple lock used for both paths should deal with the
race but the question is whether this is really something that needs
fixing or not. The fix should be easy enough so probably ok even though
this doesn't fix any real life problem I guess.

-- 
Michal Hocko
SUSE Labs

