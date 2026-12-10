Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B5B4606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=NWX97CMW
Received: by kanga.kvack.org (Postfix)
	id 340A16B079A; Thu, 10 Dec 2026 06:56:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 318A06B07BB; Thu, 10 Dec 2026 06:56:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2077D6B07BD; Thu, 10 Dec 2026 06:56:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B2AAB6B079A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:56:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 54320A070A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:26 +0000 (UTC)
X-FDA: 85527920772.09.1CAB462
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	by imf01.hostedemail.com (Postfix) with ESMTP id 59D6A40007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:24 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=NWX97CMW;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf01.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.46 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796903784;
	b=fFQtBNjkOQWlRa9zkpDqB8myE8WR1mjCNRfntlnTiacNYrHRW2+Wau0vY+78JaZ57G6ysa
	rGpQ5smeR1o6ldEN5ipTjb22RTkb1TlyVnUAn5gYYup8/pEtBrA/d0sfH9cgX5K0ayipMG
	hjvLdISMqoUTSqzq5W6XAWKYFWQudhc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903784;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
	b=L66FkiTyxY9luNS6hg1lTmdjuxXspckX608Nj3BBvxt4eBiEqmgG0We0KD6vZVoI5Mo4nh
	lDD43OOHRsGa1lUh/tFsGsRQDQPxMIBtmguPDFyDlSRtKjL1uFMpr4ohBoS/9PjpFYjxMh
	9m6ftd4be4BTV6Khlg9lCYWyX7y5kg0=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=NWX97CMW;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf01.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.46 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d65662077cso333144137.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:56:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903783; cv=none;
        d=google.com; s=arc-20260327;
        b=q/luq9t+2IArCaEjxFwzwAX0Th7kvl4iSElegoLSruDNSU724S021BxPvHK1Rkt1ww
         hP6j4f+y9D+fR8I9CtX/b0X2zQCCWsPJa9409BQvxXrYe+UVlhoocZIdWdH5wfIvGDhk
         ENSXLJN5ioGlI5omm3CklQ8XSvmKi45GzCvXqxABXmqfraCFnu/osbEVVip+ohahrW8k
         IAkh4kJA8zCfgh+TtzOB96xMnii6KYiP5Gu5XnX4m5LodlDrJwhdkh/rezechFjfFU/q
         CsxRfi00/M58sucuwhgPL5cFdzYn822FDNRMt/rdn7v1+8iPdiXUgv/tNTWxbvU4uuEl
         r1Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        fh=5DuGZ7g692HqDkNsQbW6eVo5xI4pk1eIjsx+dNdvFgQ=;
        b=MU4gqE4ifNcaFDFMQc08KGx8VEeYQEzv7aflN2A50QLtToKV18/AjEB5vjjPDoLpY/
         rpjNvOBHRX8VYA5eZgy8srh2kZn+nt208DgeNhiU64lhLfZQ8w8MGwfY23RdAat6UHph
         Q0SVQUzJm62RvhwUKVLGUF4M3slPgmSW+f/+b+icNEydRcxA8v5CeNSoUasnOHGnQiZb
         azmnq0uL24yqKpo5PVJlSGdADcfBPWYcaDASh9V8G9fhlgtkth0nxq8p91Sj2r0+4UjI
         db7n34Eq3bKqQech8ZBjSIkReSY+fsDNprWXkgIohVk+ZgCWjbIk8xta5zAQ0qNMe3yU
         HdhQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903783; x=1797508583; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=NWX97CMWfBaFl3BO9hfk79NCE/1ncgU7KV/BeYRwr26fpzQTp1f5oE2U3plgf8RPxQ
         cRlr5RNjq11zzP/DWgohVuIto2AwLoBozX3O05vFePbh6RKCLo9qYJxN8aSrfPFpNteg
         kmWoWw16C5PwkG5LzlBQPF1GlvpKDCnPwQtTjDJGyJ8Q40Bh/18zyMMD9LJC59t7yHST
         Dv75fogpCwB5oGb7xblqBfY6X93Lx6GVvY87y5ktjpu8a/v5FSOwwaSH5Zezn9CsAu25
         Sj0frY4uYr+l9CSAj+CGGWcWcbxC22LRWY4jdHibbA0yOR58lRdrdnLAlDO5enl3408u
         yD+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903783; x=1797508583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=D71iL58Gs3hGO/WGfsGr1mBe6j+OMTWjqH4xX8myCtxfsb1BE6VMN38uTLrYu8E5Qf
         sWBuSC/CgUefIU2bJhMAHHu3wDLw2fMajuqVraqNJsAciSsSNugT8UHAiQ/45WnOWyZb
         T9AHTAUqwv0BpHBd3G7s6pIkPTVgaFNfmwiqVNXFUH7h9IUZ7FTgm3J3lQwXX3U54Ta6
         lgVOZBNeT4dBySjtq0lSLExGrl9sf7TLXdX4j6+m7zfIPMrqOjBwwFqkLbshN3Jwx6o/
         aakOCpxO6bPhkUHm9zMwxUK/ZrKkRixZ0t5DFEbPS51CBUbcYkM1hauEs7yVaEVFJJK5
         FF6g==
X-Gm-Message-State: AB4q+uF/Owtjv2OihGEmVl0RShmg3lIYBgCc9FuAllrXG4IvnZg9aZ3U
	Zp5rkYZIYFLP6lzihv5nMHdoZ5SlvUqLuPiSCLaE1IJ3yhimq+dxPc8v3GhB98sSyq7cio8yxxO
	M28UCY2t19NViP7tzXZYUW6Cg+hsP5oMbd3f4MPJOYg==
X-Gm-Gg: AZFdTZfiOnMtmIVtfxeLdl+mZ3I4FvRJCYru/1eepf1tXJBamIaXw3q/p4ru3DISfWp
	VkG/qTNdJtS9bT6cK29ITTKRCkN2isRQ/j+IFYVNvsiwy9tidQsygznj8i4g7DQA2yhCvi/vDsu
	T2kDeGmOsbYjQpPyKB3ak0+6bLsWU5BKHvWDBNQNfOvH+GB0UJZQoEBS9oJFJ8px26Q0x9pDoZg
	LdAzT6hIlmwAjWwEKZEIGj/Zw6O9q8D+jwBdBO/5BffSvxd+XB9cbZU4CqqGAtzAYNf629uttUj
	jb/t/vpXNgaxhl7h9jpxQcEQ4e2EM/t0FsOkk0DsuijtPQ/fzt7x7OfTRNfcDsMcYV1PAqLrj5k
	Xphp86s5rmgx5MHZOPkDCJ2eplFiRetH+i8Rud3Bm4alh8KLQMMPpri9irX2d86XE6DGyyaYpy2
	V9DJ5va2qhPw==
X-Received: by 2002:a05:6102:a51:b0:7db:1584:498d with SMTP id
 ada2fe7eead31-7db48fc48f9mr3557176137.30.1796903783379; Thu, 10 Dec 2026
 03:56:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org>
In-Reply-To: <axqS0Bl-G4h1fyn9@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:56:11 +0200
X-Gm-Features: Aa3M54r3XCjDNGaDbg4lc1NNrn8x_OlMvjPzR5DFdqS8a3PWYCgBpC2iKvQNBz8
Message-ID: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qepeoypgextaabopkyu7se4micgenyj6
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 59D6A40007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796903784-766928
X-HE-Meta: U2FsdGVkX18Snn/G6dJYdAGzCjzrl8chZPU66kOqYlc51FiEJZ/xLzZxzx7nQM4Iwt6ZUDHQSOR+C8u4XNy88OR1a48UBBbMoLXAGykr53yXsyS+oFe1Gii5iDO2LVZ+VVm4KAXrpoc86OAK/xSxnhgHuUxgSe/92f/jZmLPldzyzsk4e3X1xhFTC+nng5ClOYUdakLlOrXp36muR5s5ge2ifQlH1/BkEjlxGTTNZtefBAk1ihTRvwQX14gm6J1IRYlpSY0rF3sUPNXlfG/Y5ajeSNfCQUIrA6RPFvNoH72z9WlQv0YuVi1jjzbtZT1EZCwQrReHPVr7Y0Z/4GYc/VYvia7kmsjXjGf0MTlxphKkhjBbAew1hvnWzZhZc7AnoRTuzFQLIsASQ3nHxpyHD74uOEli6rX9MKeaSGsUeBvoZO3UcjI93+gawBgMYc76udH7O8+XyoqbqaptHcsXhsQMW1aoCeOspP+uB9UiqsT3h3R8HAUy/cFkWZdw9woBVNYjBuGm4KSKH0DYkYUamBx/iESHHxlmp58TUk57diOvZ18QB9LKjyH60QqMs6MZk46VTM3CzQ8JSv4pN9nBujqbVjRkgI21Gno9WYYZRjheYBSs+E39jCuBev+NQ8S+sQHtDYp41++cJ0tZ+U4rMwgwMB+pi7OPCYemXcZBICQUYbi0rC8Fju5MT+HzpQjCZ9rXKki/1npj9GCdDEZ8x1Dt4fLhTRDLIIFZWBbZ6iMaxmNhhOWlGqLDnwfWGqHCC4aQSC93aUtxTG2wZnYnalCELpUT/xDpfOPeT2n/6Sy4GgvC2tX5w/jHP/MnSfBwrchTaJtrGPuIecjICDA81kfbHZxJeW88hqlDQFlTNw3cLfkzmo72P15K6l/IHN4JKqSy9Y9gi9PNGXJ0e1kA47cYCpED5/L5xepBJjtPROI1z58sSYxVskajZNJpCnmy8l+TXISsLEA94psrkHx
 x/7iPkWN
 xku0Pgt0kWhHj6kX86p1fnXjlJLvg4Nd6RDDhRkPkZ8ftUFGlmqgrWQsbeWnh7DbZr1ZVXcqnlrf7h0khkR412UFUV7iGMPoTAz4qVuri419OXOBNWQxrC59Xyowjs4cPF0C3zC0GakQMmQYlovDEMbH62girEPnGmm7WWrm3HnAVi6aiVF7FG3V/uoJ7Ap7584OTtkaZTec+/0ufNfTud045pxSpOKKYliSr9gm2ePFzblmZ4c7oSGwIz7ybEL5xJn6PeYZsmcFDeS5J+RmbGd2/Q/XHRrsNzjSw/9PddpT5SuuccBLTuK0bEivaYdNv4viEuqjLeY9wrfwSDau6MiQUVFPi7ljdcsXLk4ZfR1DjB/w0k35fQIJZuzXC+Dp49tlIGdhBZ1w/Sa84neKguGCukugaU8u9Ji63n9qsx9MrbR9Xs/j2pbU13HQWtvaTJgjXTgTslK5mf4JAXJ0jftbAbsPmyTCM2CKpvYC2uA6HPOyr5CwSsnshJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org>=
 wrote:
> > >
> > > Hi Avi,
> > >
> > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > KHO requires a bunch of memory to be migrateable. This conflicts wi=
th
> > > > applications that preallocate and mlock the majority of system memo=
ry;
> > > > they may start, but any reserve they leave for the kernel will be
> > > > shared with this reserved movable memory, and OOM will not be far a=
way.
> > > >
> > > > Since distributions are moving to default KHO to enabled, add a way
> > > > to back off without resorting to a lengthy system restart.
> > >
> > > They really shouldn't.
> > > Which distros do that?
> >
> > Ubuntu 26.04.
>
> It feels more like a launchpad bug to file.
>

Here I can get my patches rejected as too ugly. That's a much better
experience than launchpad where I just get ignored.

