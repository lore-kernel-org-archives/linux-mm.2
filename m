Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99304606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=itWHIf3K;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pvVhnmvS
Received: by kanga.kvack.org (Postfix)
	id 46DFA6B05B2; Fri,  4 Dec 2026 18:38:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41EAD6B05B3; Fri,  4 Dec 2026 18:38:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30F566B05B4; Fri,  4 Dec 2026 18:38:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F34DC6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:38:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 325234056F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:38:09 +0000 (UTC)
X-FDA: 85507916298.19.4EDC464
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	by imf16.hostedemail.com (Postfix) with ESMTP id E6BB718000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:38:06 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=shazbot.org header.s=fm3 header.b=itWHIf3K;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="p vVhnmv";
	dmarc=pass (policy=none) header.from=shazbot.org;
	spf=pass (imf16.hostedemail.com: domain of alex@shazbot.org designates 202.12.124.138 as permitted sender) smtp.mailfrom=alex@shazbot.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796427487;
	b=MHagr5Puk0tar2kwHlmy/nvs2MXSPzMBqiZaQ644y+VqEPtsCapuC26TUorI8dCUeS9nV7
	YvEVw59QMZFhso+sB60nTA+U4yEj6b0YaJEL9VOR9vQJdfIm9wDsGwB5bsoEPOI+FMQHr4
	blErlEX0Ou8jrdYt/1C+3Uc0A9hM8bI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796427487;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=;
	b=iq8TfFj+WvyA/NGfznhBF2gCKnYQJP1420J4U/bW6x5cHAPQaQixAI7p6idmpDnrWddncc
	NhvGCmFUIskVnrkR7uLQA1Sa11YLpBsEMRPoEkMjE+kkw6w8MYo2l7n4Ohg7LFKCWonG8V
	lRFAiMbp7UCtb6zDRKkcb1L+lvxy1fk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=shazbot.org header.s=fm3 header.b=itWHIf3K;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="p vVhnmv";
	dmarc=pass (policy=none) header.from=shazbot.org;
	spf=pass (imf16.hostedemail.com: domain of alex@shazbot.org designates 202.12.124.138 as permitted sender) smtp.mailfrom=alex@shazbot.org
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id 3972E1300577
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:38:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 04 Dec 2026 18:38:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796427478;
	 x=1796434678; bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=; b=
	itWHIf3KSf/KNNXoOSUZaATOEbyMlhn7hjDgK0dlGdlb09rt2Y4Jl/IMAKNrAj5X
	IQN0cH9tsacRJTz2lpdMRfikohMlhZVq7gE1U+epsafDgg0K1ZTfX3TLG+HV/V/I
	5umImN8ssnkwQP4na6lpZnE+2j11+BHGPAc5maz46DCC4yEm4rCCv5RNH8BTFQyy
	97PZbyaeBXdtJVCQJYtqKB53uhWdgUhqbjQY/No/YWyEUOFCOMnB0yZzhgLY7DiA
	b9XI04dwz++DZBsHjENEM+HOBJvsd2z84ek7mjp2+hDo9HK4ZlvG3oZhc6+nnm+r
	6Ahj8rKMZlGpb3XXOpS4eA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796427478; x=
	1796434678; bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=; b=p
	vVhnmvSDM+MpTAMkZ6oo/ExgmZjxrGT02abu3BIueojsE/+BVRqMi7olRvf+ZRCe
	CDkgeBC24HksS9iudwqokVwqIwBCVfKw0euYf/XanJS2LC3M/GzXcslWFuQzf8c3
	M8oaDNH0UoO6hqsY7l1hn6PeXf/qTbcOk6Zf9g0l36kJiX9OmfmlmdNU+twDS4Fy
	bxGF3071AHN1dhVN7PLBhTKi1NLCK9n4ZgS1Fqi1W+L+466y731sRrcdUv3rn/l4
	Nwdf3BEkA+VOnWmRbWBZZruMu84djXXc/JZhAHQX8P3HPzYAqspeFT6woKR2iFQ3
	GWQaP3VfioEdgdBnPldAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796427478; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:KKTWLs+cEwONKt0v6oOSb8aEPpZwffaVUfjksF5KlaccWrO
	wDwH/CZZTzutKAsTvOSTdIG7VP3yduR0D1DBssr5HmhVgjvleMIUScKa4mft4nd2
	AaGJqHkx+vptnE28/WumrJa9jqLPQzmksyDlQd6clowowyl/qOHcCB2UwHVpVTQw
	GDwBusgx3WwZkjXvtFHS+NkUpqh0pq/OORQfoqSh2hs771tXshAlS6zBNPnJWBbI
	D7d+h+G5HjgYE+zgtD0RTPdcdkZxoHw57385KM+F1at0E5m2DRsdnmljm6v53TdA
	cbkj0UHYw64VVuyNZNMDhYU7WdUFhZ+eTkeYSBA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:98YG/fG62j6HECiiAku0UZ7BBzE2KGrPPy5yUbCXFxM=:Mr+CintTRC7OkVNZVwU29XsB2S61VxhN7bd7fIH8m/I=;
X-ME-Sender: <xms:1k4Tayx5ZcuOwP1iyZCloYmqHRXeNXzrl4cRxDZAnUcq6L325hkz7w>
    <xme:1k4Ta4ceiJFX1QTYezuEJGzRP0U4NE7EkELHMwsZY9TlDg9wkSRCAlZbw_5abdce1
    CaaQxhTuajpnczHcAuiv-SoM3IHmrDIawzt0ysfuuwdnL7KDsE1oGnA>
X-ME-Received: <xmr:1k4Ta49nuAFxpGXwaMh0sXXrKbbhzPi91MOEWZ0hC_Jkcbfu9fNdinczTBRWYA>
X-ME-Proxy-Cause: dmFkZTFS2qnVtvFrbz2gEnYNW/9FdFahgXkakY4kU3y+ydv8jEsiOIkrwchPVeLIOVCQSj
    tYJSEwmoY+WSZnveAM9zJOezqvFYZp8Dlr/QUyRE72MbdMo6xqFyifh6PK3U0LggxUJtqd
    HRwk8cOHXcaXr1UFyAFovqgC7hNabVIQA27I6HjOJc3L/nI/Lm9cE8ajQrSph/CXDcrjE6
    7k8H8fKgzyVigSQsOGo3mxhXxhapyMHqT9LAR1HDa/zFinWKuCqKTN2JTI5x/KRj6hVtJw
    TZHkKVGVZfj0qr9Zl8NUJlp0pkmNYtbTX7Ht9MOqgqC93GVe+PQp/lqU35YeH6gLXvG9aK
    YRUmngdtcIX9swB/Iy3/2RKET7RJQIvAQZmu+aETWCKb/LKtHizZvYHg8nbYWQd4qIfZqg
    uAYw5KTj9pidiYC+jc6mC0JVAvX9lEXHNWxJ70afrLCLgMxUXTs0OBCUW4Y0eBcWfsZhZx
    fyMYTWN+HTfEGF0UrR27nN7li/XjhP0YamV6qfckDTwJBTNKjpwb+/bLXNoC0fv/OOOctS
    K/jA8j2liGgY6tc4XXouxY3ZX7baPGTdWhOqKYqxOFcYXmyYLHGOTPWc4NUKDvLo4LCnYH
    DHjAfzzQqKJg90zkQyt/1WZsgp/4XC0FQSkmjd1JpYUjuidusIZBDofRnByw
X-ME-Proxy: <xmx:1k4Ta5EawOfajchyvuJ8yZESqpkByaufJOEVqgRuisjN7FpYtMpZMw>
    <xmx:1k4Ta4TbjCFeUS6PuUHD_BMTLOZJUlSOYIx20A9fHU6d-H8kpf5QuA>
    <xmx:1k4Ta9AYwcOXbjcQ82nA5GOJym6wLnNhzAbb22dU6EMjoBWcyYvf_Q>
    <xmx:1k4Ta6jvSesD_1vS0WA1YdwC4lXunjDa_yR8UgSUpJALuwJFgz4EtA>
    <xmx:1k4Ta0VSZwOEUS2BwQu3EcCkaqlRlZ0Hs5Z4woY3idI5uqKr4QWraNKj>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:37:54 -0500 (EST)
Date: Fri, 4 Dec 2026 16:37:53 -0700
From: Alex Williamson <alex@shazbot.org>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Manish Honap"
 <mhonap@nvidia.com>, alex@shazbot.org
Subject: Re: [PATCH v5 2/2] vfio/nova-vgpu: add the Rust VFIO variant driver
Message-ID: <20261204163753.4b4a9df8@shazbot.org>
In-Reply-To: <DNCC79MFJ5XJ.1SSP2B0CI7AYK@kernel.org>
References: <20261204144900.286240-1-xinmengs@nvidia.com>
	<20261204144900.286240-3-xinmengs@nvidia.com>
	<20261204161200.59447621@shazbot.org>
	<DNCC79MFJ5XJ.1SSP2B0CI7AYK@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E6BB718000F
X-Stat-Signature: efydy9e5ykgudgtifurge85o8776kpnx
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796427486-61554
X-HE-Meta: U2FsdGVkX1936oH2gMAnmLwcmT91vg7vpEgUWc50xJW5XTr/Qv091lDG4SoqPJ0VgQ1UV2jyvVpes7emfK9zi4okEnSiIfeVVrXwITaXuIExiBpmGdKH0oKhuLLGUxpWRVZLEVQYOSMXMv2fbtzLC4sGJBek6W85fEEsJRZOl9x/kCb6L/eSjMuuisS/k89fHKOuZ+2VLCecgZeoTJdYG1aygk8GeItgvVXKRIjOZwRTFd0D49w0xKKfMor5dqdpftH2ISVKnWaRarI6Qv+nT54O520GqeNzybPgHlxp2fT5tqHsrREaBkXamkmMWEeY7pLJbz+hL5QMFgB0h+CjIqAB8+MqumCDwHs1J7wpHKVtk209sqISulSgU2k8WZoI/+eE+7o3SiOPYgOMGtlmlkp1CRPOnyCyPJTe1vvQzYZHyH9aeR/Tr6hARUhyzC9flVcAKl7JQ9qeSqFUv2UOW9Vd/SgKwDHZyVkSrkFSXgVKvKKSUKknCgQ2FjCUUjjF2k6O1KuTpxYtZon82y4z7TWi/orTKLRjO0p+E3UrOjH8iCcUTflu1LU4PLhhZ8S3DTSTrSGfpqf0oIGcWBQVfqdtip0wHjPTAIkhrBZMNlf4MGRsEqkJOdQScm7D0o9/ieIzKQ/0X61svOGJJSw6l14Y8ee6mqLSMN3Jv2MmKCqaHDoOthCbPM/JWyedEIZVY1mZGU07nuHupl3kZQh7WLr+WUIqh6C6ffMEnHSE5e28TEa7qoTudv1RQmYzbfzY2DSisE8T5IPAaZs2DQjJAFx5iLMTW7H6HgLU1boa7Pbht2oYy7bDxlE9r3NoamdjHA9nxR+3bJh5wMd168juXew0hQI2BejmV7k4Xq5Wv8L4NcFqRwxiorwFoSkiRfM/NMZjsQajEagNIa3+MgC4uoA/rrCiEHIIyQcuyPiVPp2XENUdI5Q0s/GYD8VgUK6L8sfWlpwnc2WiK0h4trE
 uuU6xBTn
 8C4C0I3zRUWp698yMOzoxyhX3u28fnKKq56bB1MtYgfzEUSNk6v6l8fCZMMTCZgHfNhztGSOlLvCNwEvhVPB8mtID6H5M7kBXWNBoTc9JtOvU/eyz339Klxb7NGqE3pfta9oV1glv8plsGVHI022mOM8zDjSel5q6G9kxNHfN9h4UUM3hl3ZPCkY4dEbADOLzQ7I2FGIN/rlSDV0voYH6eHzcHYvXMpTct1f5XEP+b6S6BewPdpSKcZcNja1qV1wKEp/7wInwMyy7SPY8ZYExvgVGYTlBrNa0zGwL3WzTFI2LHok2iUXQQkxdgnUnse6X2Y+nyl5Mp5FwuVrveDLz+fLdxz/GlaTW04NhcKofxwl5Lpg2KADpnAkh2Ufl+bv6PIET7bQUVWwpZclxP9V37pY1PwwkHFlrVJ5AiRf2jIhHtEDEYMxV+NjgQCdPXLPwbG6XcZiSoXKdjGejrU/w+FyFmB9JP1CYBh0opwWQ4QBhaNNtKxxbLGY6Zf7sl6yCyTFklZghV5IfnAb+nJD1IgCX46s7gh8uJ0snuVzy380SFG7tsMLv8XD77Fmeb2HuPVb9ahDFCseAj2sUTTx3y9KrvlLOa1VXF3JQaiivfTBrRPBB0haRkRU8ZeWYHo/Bf+FHkskJNctFVQk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 00:28:56 +0100
"Danilo Krummrich" <dakr@kernel.org> wrote:

> On Sat Dec 5, 2026 at 12:12 AM CET, Alex Williamson wrote:
> > Why do we require VFIO_PCI_CORE is builtin?  This is not really an
> > acceptable requirement.  
> 
> This requirement does not come from the driver, but from the VFIO Rust core
> code. It is an existing build system limitation that exists for all subsystems
> that have Rust code in the kernel.

Suggestions for where we can make a RUST_VFIO_PCI_ABSTRACTIONS Kconfig
that depends on VFIO_PCI_CORE=y, allowing NOVA_VGPU_VFIO_PCI to depend
on that and moving the requirement into Rust space?  Thanks,

Alex

