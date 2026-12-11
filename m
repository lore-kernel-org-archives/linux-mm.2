Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4410D606A336
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=XTCTI/Go;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S6fkZyFj
Received: by kanga.kvack.org (Postfix)
	id 46E2D6B05B1; Fri, 11 Dec 2026 16:39:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 445EF6B05B2; Fri, 11 Dec 2026 16:39:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35C416B05B4; Fri, 11 Dec 2026 16:39:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 12F596B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9E451160B74
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:39:58 +0000 (UTC)
X-FDA: 85533020076.05.B7E0A03
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5EA6A80016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:39:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b="XTCTI/Go";
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="S 6fkZyF";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf02.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.149 as permitted sender) smtp.mailfrom=arnd@arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797025196;
	b=cHkpmW1I8buIw63bNd6md3QGRsbtznE2XDXfi8hQuSI0Dm9bYHh/xfPWAeSjdu5B0hFNb+
	8lFf9K7i552SA0KIPMGRqwdlDsbSJlVoaLaKVTBAAeH/PlRK1N38uELl0XDK8VlwjkGiPa
	/CnBdJa2RgZKG+De4kZ+zJGVbb2fJdI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797025196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P7QCOyHg3N8EyqUwU7KXxYK6CUUfVISJdBSzR/52Hx0=;
	b=08RbmpRbor45ubbxBJ+PGfeFqrdgIRBr6tUCh0Z8M2YIQ4XrMoLyysuxsyptrsz5p7Eggi
	+9SQF3dp+XFdja2IglKe3jsYAyhv4PZ96ZC5M8o9KkVyaNS8e5plcKiWsDFXztVgaHnCir
	3bN8K6lRdgLFkukK790TqH9ZN42bPwA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b="XTCTI/Go";
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="S 6fkZyF";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf02.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.149 as permitted sender) smtp.mailfrom=arnd@arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id B1A4CEC03E8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:55 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 16:39:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797025190;
	 x=1797111590; bh=P7QCOyHg3N8EyqUwU7KXxYK6CUUfVISJdBSzR/52Hx0=; b=
	XTCTI/GopsV5NtrRMq7s54JzKTY3sUdWXm+Jwj696ha4AImuXDAE0h8QIYgD+Qgc
	sJXiswNSzGGaISHshdl2B5ZvOXIPaBZF4QmgXgEtdTzMoasA9ZmrErFIwq0XwUsx
	pZXdyknWVjFdyIM+fqKJ/mOzzVZuFvruv9qv+esrYabtgzFeqvkRqH2TsPMNPpyA
	9smbAEIKIHtprq9L1M23ljKuOZ/zFE5qy2O9tqpPp7hCzmJfg23qCFeU1JcAkWk0
	JXnnrZJoGCd7VN4DRLB/GtDXfL4shXI3Hc2tXWh7GjKCnbugnMmfMFe33Xaf0vVp
	3kT+4ceYHD8ND31fuZUgdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797025190; x=
	1797111590; bh=P7QCOyHg3N8EyqUwU7KXxYK6CUUfVISJdBSzR/52Hx0=; b=S
	6fkZyFjDbGZLI9VAIa1Xhvl7DbxctfGy5LIYYZA/F6IY5Z4DoHmJ4D762PcFEEbT
	DSzl/xN3HhnELbdrEDOl2p0cV1gct4QNyS7cC6bQT4dNl0lRC7OoPzzPV620l/ZW
	QdIGsOLGEiVz5sjWGcKFoH1G74bvAdEIB4nAYz1Ic3VNDE9QS4IcibI5GSele+ei
	yhxtGqS8gXGM69s2+iVr102zLVHaJ4PBVuQNL+3kmLaI9b1kSpt84xleclFkJIdB
	b5qmcczqzisSWCWXRGHaYKHv/J0jEF6aAt3MrflBkG0/QvKPiDafMdGB8S9oKneh
	t+JLW7VL7Q64Fjb5agu6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797025190; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:QXV6UVb3O/AJmA1a9jGYv9iJAGVFjcfocXGVNvBacAn/rVo
	mY19wsrlCV0v1dr0GmQXfGV116AU/12bT1GpUWizci8K7MEq72KOiK6SIfb+XIb8
	Qqn05iIRJdKJWvYnlfcHx9qTqWBg6fzYMWaSf73ek7J4i0ToM6BN+i5VB3Jz6CR2
	LeLNbn5Wox5suR3YoMsb78OOzVKv+WCP/ldXxkzCUIcjqr4bjbYOOJZaDKiCD+u4
	KTvaqYworZnFjviZvc4bnmHZoR79TAmte6jD1EHiKbi1k86ABb8yn4pBujbTKgWu
	/UE49rGt4npeOmEPjNDGSVT2CAU+5v+x7SjlIHg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6hVM0RQTAgBb0v01cCRhxAud75aTxUrQjlde7G113eg=:TuKnpZLD9a+V3xi5oaBwmD9b8VHvpxrqGTYnMweZsz8=;
X-ME-Sender: <xms:oW0ca9YkvWrgByyIMXSZsPNpBwHD60UEWrqYtab-cgAcWPsDVduDjA>
    <xme:oW0ca_PGd8Y2fcWa6ALXi3H8Ro-8X3-zzT78VDdyASOnlvT6H0tNDdRKBITRF_Fe0
    AisJ5rIUqE1mb7Sv_geO75V1wlNZgVMCjG_Ay85k31Hv9MB7G4De7sM>
X-ME-Proxy-Cause: dmFkZTFCtRKw+L3Rm3Hxg1gQLtpaFftpKDRRyKS6f7A5ekV8dQlJqm8apmNY/v2Z/pmtYP
    PTlDzNDteJhapNvE6JH4r9Wa5DO32ABVNsz43NuYLfmWcb7EH1HrsW1hhbCD8Fcz9PC2j8
    YtGWboGNvFYDesci2IdHIDEiPEt87GFKw5LNRz5R+/mIgBUydQTzM6ChBVoyIQsCB/WFtX
    pi0Z8xPeg3KBDU+NEmfPGzBrSpmC8BQV2guwcUu043AqudvuXla2T/LdIOPl7n+SQdnFic
    5tqf35CBcnLEO65jPmO6QkAgevUO9RdEFntdZb9zoK60Y28oyWYByVGvGxeNLJLALKEzTN
    t+YpS2hkJ+qp7YFaXitaHZLqXpJrcndBj+fEPlDn3bVAlj73pVYkXZNH8UqWhB5gwAAQoT
    fUWT/pySfmbF0WGbmnLdZIu+AkpSu4Xa7525j165aPWMzWt/90KP8tpH8KGjDxdk10FGJu
    ovVVbgmtlgdz2ICvsOnWVXtbRc4CrMrRymdIKV4GWmvYv3OXnEjpwyWCx4VLjyELLICc8O
    hnRymutknKuAq3t/WmOmttSwEknI95BAZI3EsTgsYW6pkQh6Vg2IBoYPZEnr3zWTZ5Q1Qa
    FghX5tyGiwg1S3OMN1AHzLChXeEERl1hKmCajGmmcvN33iV6+wRIF8VIh1eQ
X-ME-Proxy: <xmx:o20ca9qbbHXKDYw5stJz4S0ZSeZ-QbOWqFtKLmEedA6uIgymcNkGxQ>
    <xmx:o20ca8C3HI2DE0siL07aaiCI4LsjzclbPGEb9HTkwia98AymH_1jDA>
    <xmx:o20ca-pNDAoVtkOOktsPrEyFoh5x46cLJyS4RLX8ch87KbpbjQtioQ>
    <xmx:o20ca3B9KpyIz0qlHg_QtMH395zYnktlhxZ8r7G3w2e0ggwo8QJUIA>
    <xmx:pm0ca8nc8N8boVhh3qEjeFAVMAEnJ8QsIzPafP0h5Xgu5q0YZpeBJAi7>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5072532A009C; Fri, 11 Dec 2026 16:39:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AC4ZuDaUD-5g
Date: Fri, 11 Dec 2026 22:39:05 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Dave Hansen" <dave.hansen@intel.com>,
 =?UTF-8?Q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>,
 "Sasha Levin" <sashal@kernel.org>, stable@vger.kernel.org
Cc: "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>, linux-mm@kvack.org,
 "Michael Kelley" <mhkelley58@gmail.com>, linux-kernel@vger.kernel.org
Message-Id: <07490901-5ee3-4f69-9c3b-8967d8b8f6ad@app.fastmail.com>
In-Reply-To: <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
 <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on x86-32
 PAE
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 5EA6A80016
X-Stat-Signature: 1ukafn8dy4btxq1ftqpa6xwyu953ztob
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797025196-944391
X-HE-Meta: U2FsdGVkX1820NFaHOgKVy7QgwAFag7KQZhCkrvM6Sf78imDOfCr0bZR8lPcTFO5nDPRR3V7qkNVRkZIxjj/4lM7Z1ZO7J4aIJsCTtnz67mN9YktBWHdMH/nW4ipxWQkssTxPQ9dzb+DXuv44CO9+5T0UbPioXXU8GY9yNnmRBmqknuHYucyyc0xTY0QNi6G7xtj0PVAIDpqnDxgL1jlda4GLP6u86g/izPBxz5+0iNX0xR9iDPnymAMt0RrID1iccto7vKGkwbgPS2KpnnJJcOtYBqaNAgAKwdaVe2qXL1CaJzFhgeB+MlOPRhhgCBVtAfzLe4NwukVTR9S82WfN3Bvd6x/h+J+UtTc2R3xwU8/B/6XQs9H57avf+XkSSqhFpNXmpSAq/4iwywxbmsCgeOOwq1RP8aNA0xkdozOMTlIEA0s6tZdFE80gM3sCqzWLPqQghzCb2ns5C7WtdaIqezjYrR1BkwGhcV1Ka6K9Mp7tYrSp+xFPSIYRhSV0ZKkV07qirvuEqlM3ad30Io5cxVerVnWfBJm6gsqNQPpznSn/E+6GNqNWP8K5CBJKGX7UNGoi3ErudlJ+NsNuFOPm4hhZBzhm8wcIshN42B+c4uGrXIk0Ke5TxBSeSb8s2QE5AUUr4N74wFe8xBDphOVGVj8acibkAPisChUxr4uhoP1IoNJIjt1c/dipkE2p6KD5h1Bsc29kkoCSezJ7uSc6oZQs9AGUP37Mv6wm93vapBhITcajOHY3MNO5NeWQeF6ZIaAOUG2rjVyJvJ8dzmnaRuCLRztJwGunVO+IjYHNgqVRwlQ4axTRQAEYwXnYaInGPj/8AWvjFj5o551ckloWusftTsj4HLwBONSe0dv2BrUk5YXoaVjothjrjWDYQH17WIpoEVxCMdIVz38nUxnOhVe28tNShlkO5qFbHe8BsUP2FkjwO7K/hf9sOjqD2NmOySFHIwXAFZe8VnEgqi
 wHCXr0y8
 4ypfJpOMbucyPK7zUzACB0gRVrugHHsdkKFDRQCIe/kNl/8lqdECMHTZlA9/k7GYO0AL0Q4eUpMUHepomX3vv9Eg7/T2NtNQKKuqEQFjaBdMDa6na7MNYtM6wvz15ntM/MWTlQbV21rr35P3UJacxf52kPhPZQgapyheypO+UnznmZWrG4ZPHFcYStO/h4U5e6xQi2HuaHhdHT2PzHu8pdapWtEEi3VlvnIoIV9J0gmQDqX6cvTFPSeMJ5+lOzLm76VOT3jr5gPMR5KTT7VcZx6w165oqsQ/5nuNqzqkd1l4dR95Kedg2+o1R8jMRJd7rcu8+RAzZ36wF9fqL4XUgZoTfj+DWt6U4mvaDC2nj0KgHC4fPi47NRVNUb+mQ4wbd1pwxp/kq8NPkzbt1yJ1V9LtaWsuGeerlNFwynVSLkttaUtig3YVoT5EtrKYT7eMOr91dfGk3vAHtdknYwRRW2waJhDpuQh7CA2911QL6VJ936sLfGAwj5+m7qIw3T7QgiRgEB8DnrapAXTAOMFUWEBfxyw8NpL5eaHgYqqmNc8qSoXm5KSl8BGEmF5OvjlCK0dL3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 22:25, Dave Hansen wrote:
> On 12/11/26 12:07, Radek Marci=C5=88a wrote:
>>> Why on earth would you be running a 32-bit kernel with 4GB on RAM on
>>> 64-bit hardware? Is this even consistent with the current Debian
>>> advice for running their remaining 32-bit builds?
>> I needed to compile something in a 32-bit environment for testing.
>> Incus was handy for VM setup, but always uses qemu-system-x86_64 to
>> launch it, which explains the 64-bit part. And I bumped the memory to
>> 4GB since I knew x86 supports it, an I wasn't sure how much the
>> compiler needs.
>
> There's _something_ else in that setup causing this whole mess. I have
> run 32-bit kernels under qemu with >=3D4GB of RAM all the time without=
 issues.

As far as I can tell, the analysis was correct, but this only
really shows up when there is an MMIO area at a >32-bit address,
which is rare in practice because PCI memory BARs usually end
up in the third gigabyte on 32-bit systems.

IIRC there is a difference between qemu-system-i386 and
qemu-system-x86_64 in how they handle memory and I/O at
high addresses with or without -highmem=3Don.

There is also another issue that remained after my patch to
remove CONFIG_HIGHMEM64G: we should not even need a 64-bit
phys_addr_t/dma_addr_t any more now, but my patch to change
that to 32-bit had to be reverted because it broke booting
qemu images that have RAM at high addresses. It is possible
that both issues had the same root cause if qemu attempts
to put an MMIO register area at a high address.

    Arnd

