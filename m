Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F33FD606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BpZAZAjx
Received: by kanga.kvack.org (Postfix)
	id 170576B05B8; Wed,  2 Dec 2026 16:04:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1017A6B05BB; Wed,  2 Dec 2026 16:04:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E64566B05BA; Wed,  2 Dec 2026 16:04:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A80526B05B8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 12BF2A0429
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:34 +0000 (UTC)
X-FDA: 85500271668.24.FA4F77A
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf07.hostedemail.com (Postfix) with ESMTP id E14B240013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=BpZAZAjx;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf07.hostedemail.com: domain of paul@paul-moore.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796245472;
	b=L4cU+Hsxl5nwg2lYR1E+GXmWlLKl5JL7lo/EjkbIMprKB74m92f2SZ4X1nbEoc5JdF9AyD
	1KD8hrd4vglaXVALk6KnhZjVZSNwSpLcUs6kwqJwSZitYyyjsgkjBPKX/pr/ZNn5odqWL6
	In3/jUDzn3UmHFIMG3otjd3wYfEknz4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245472;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	b=Od2iLSB6EpOAlvPhtRfjCJxxd3LYMB2jHM+QAUSGVuOqwP+aiMQeOfB/vA6Uycn4dOns57
	30a+k4HnbuqG0Wbsuqr+oOfc/JG1wm5TGz10wJfR2+I7/0gcPOY7wvNYPXMxNB9DEQUqR/
	ScAQ+GPNV+zFGGS93cIwjqVs9qPj2w0=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=BpZAZAjx;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf07.hostedemail.com: domain of paul@paul-moore.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so5465690b3a.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=BTdd72D7bg0/Z32I9Nmg9QZ4GPjidO8GvsTKS99Gj+Xz4EaWKpAeS2o105DgB8k92G
         2uGpQqiJeemsHnuru9OSkL1Tsx0E8V7N4S7pxxS4JWEKJCJV6A5HBRIFQ2KjBkmySW8Z
         DS9Xdj3d728VuXPphA00zXBVqqwMYvVsFYheYdnaMIMVSVWuTJssWBdnqylcLPl6Z9/a
         Pxi7t/xrWjk5UXK2VcZA+k/r/Z6VGaDgkst5nZ3uaa3S7o0qG10NkuDNMGEEX2JtR3li
         6zpKPiS4631VpAglVKvQ6vaOB5LGboXJjjoa75vvPOwyh6BEsL3SJZt2397vk8Wa/LKF
         VjFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=Wuom9xcU4R5XOVZFFHsVNIc0XUShs0gRWB20kQJjXVM=;
        b=Nq9uPysMXP+vJimKMIglYu4frBx1ezBkvVNuWOz2kROilL1xJyNHneusjIkz7h4slB
         kt5iPf9afST4/lcAJ39O7zHBv+uu0rRJUgwtO8/w4PjrO7LCXaU7NJMVgXW7sGN69cqH
         PdKEV2wo6BbhcpEnh2IKo/RR012C7G0SbY8FTJxOMH8aB6kG2HOTNRqrd5oI0FHCUfmt
         ZVTkhWcOM0TSHNvBNj/BnrbhuyVeaSbeuPNsOyzTaHi7z4jWxZWbmaQ/Ys4x4FfZ5/Nh
         N9Nx6rx/uxf2tKludjuyM4CTiMgDLGMG/csiDIZTfeeEeTfhvVelel3ikaJbcEgxNY3K
         1yAw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=BpZAZAjx84nMOgka1RjgD7QDwneW8Qiz96175LRnQ6d5KINH9rTRdg3IMeocUni5Il
         i1mpd8+u4w0qybyriv0hzXawaVR1Uqv8zZjlGsgBmf8XD2Psw1RZ3jHOWHCHNOdroO0D
         fNh/aNcuo6TIlmyAzFF4FqMHYXW3ZMGF6q1tnuI14xe45Ux9CSwt/T/89Se/70aBaMOL
         Fm709h+01apy3T8JTuuvxkaQALYXRi2g5c37w8nCYDfbK9Fzs0Fzwkk8r1hLPOxVvOkZ
         KDU5cNwvWgsc1ie39XAYo5JiwqwGd3wDpxu/4F74EUwb5YkZ8ERnkrRUTZVL6mstFTAL
         e+Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=m291UbdEuMx90BIuUST/paOmWKnY9ZwlajPOc25e3m4Mls2RqYxlqmLsoUPCUjaaCd
         2+Xmm6m0GmG+yVn2/R0SEA4nDSDKRZHzTeCNKNgZ9A+PeR7DoirdV+zcCWZzfmT0Qcyt
         UZc0wPLji5JEvq05f88IqoER1Xu21blIjthoB0daz+TtLpdKfL8zW4Vs92iIqd2uTHTQ
         wmGNugP+yIism8xID1C7wes/3kEIw3Uy2XjdSZsp3MeueGvfqJeYLPehgHbUXawFxLfF
         4kWluVp5E+YQElQWoIBdiV69RrDUI0/zWux/wV44SQSeFTVoOhN4xkFfqIZOoC0eNt0S
         CkAQ==
X-Forwarded-Encrypted: i=1; AL+hErG6NXqAUJ4Wx9X6r+SCqhioeF1B7KR1c5eu6tOzl7LusHIlhjiNGtoZhL+lhAAMdKOQCR7HuNCwng==@kvack.org
X-Gm-Message-State: APuU4Z8p7xW31JvIaHkgCuaRdKEmRokGJ+pavE8p/RazWppK/w6Re86A
	KBAOfRImu2yWeYtMe0YlQfvfyc3U5MLaX/TItfaOr7iLaDONA0uqlE1xXQ/haCe1ZvDP6fbwkkU
	AOmF0l8mv/Mm5KpARxw0hhp5U4Tgw/Pzl25CUR+ch
X-Gm-Gg: AZFdTZeR2yqE2SIb7fNRl2MBp4f2DxsVTknSPu3PVmJT9sMIR94ipZVbO4cIdIDvPyE
	z+daAwJwE+ARx+722eg8EikNhj9zQUfk8K10yknlJIJCSdS5vDvXQIlvHlxRyafwy97nVwB4rPE
	NeMZ7LspzjgTYOvAqS7Z80TdqPRKMIr0z3oiLy7Pxy/JMEYQ5JtOazZgFSrIP1mzEqMfug5bY5B
	etaIDPSbeeDR8fjSm3beMs01IsBTwM+j47R46GKj+vBBlu7I6VQBoVMggPEi73FSpSvk1f8zsVe
	ZDRyx5oW75xDEk4CRm1J0QprR5s3cQFJE2w3o0Fbxc+0+Xxt+Flq07NMGwX5eHA1S+4dHEFcXFv
	EJkmKfKxQ1o5yRgZ0si2gsUOG5fvdPBLs6TUedhhoiC0j4IHqzGQfv986TlxbBSmBfN1v
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E14B240013
X-Stat-Signature: 9w3shd4pmj7nunruabq9jksn1bdbjpba
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796245471-807716
X-HE-Meta: U2FsdGVkX19ufJNYH2s+yHhzKh7zzXw8qVcULJ+GK7oWwdaPR+7OaN3ndrzM1wURFEDnZqQPaj3yZ76OlnaDRNlRHzEgWsRTErdBMygnmPFJvc8SQXrRrkOXLBkS9GbUr3AlLA3jjAJNqfXZ5K2wkRCftsYibnq0qWgYUoXy/jFGqKmK6XMnd8SFZ2yiNEHtwka1dN48GeJ5aA2AjBMgTpRewk4TqOsqxbqabyTArLgGK1NmjBmBx24aVYHgf9I70ZNIkxSVOHk+djxus1THdWQPGtDB6CRXrd7fQj2Zg0Iko74YmyqEsLQaNL9Nrfm/ybSWqOv6VJj3wI/6bMxfvqG6HNH67XwYWiRmlLes56vpJNx2sO6ExDV0W2YD3bMDfimxqnvQ7Hj/nshMzDIxV6BykFw0lo9CvoFJQ7V8nAv+oVJlYVTcgRWpQaBSl/yc7f6TDT98iu0fMUnDnQ8x4I3M0DQqc2boikfOfxpQFqbkVP1st3Wou9DSR27dQ9BGurW8tkGBahfbHgB/m3ZFR26F8STrdYWM4fL+yTKt8aG55R3lHT24bq6FIAOZv6hwNslaZ8cGs7orDk2eSrJ2fL37VYVNy/OW8Qs2ySMxsfPsbBsN97OzovfbGqmoGvi6jrQ4RP7sefhKVr2xXAxy1m4QcQgzMOApoiS5ne/7eySK3g44OVIJOf65KUdLHMe2fAM+6E+ZSjr2URZPiKjS1ulKnLncQTZWyMHPD/PvuA12A6AAtOMaOZj/cAfCJB15yZKyKpsZ5pdMasXH+o/uIf0WfgzVNpHWWoF6/Jmc9kziN4nkBLs3O2Ce8aCF9VI1OZat5e1DWuSQWrhBOGL3O4fDOxp36SwUHfDHkqCijM0yR4/pSK1p+VYGjbkCeJ531/dxy7zbAxOEbLnNMNU3uRRJZypXziltpbxElvVHdE2JxuKXREgC9oAcSDUb0JSVsdvNJNkOXCs0s4Frhln
 uJPz9Fla
 7ACEemV3UTzgxIPdZanfu1YrC/HAUCYO6ZjJna+1h0bXZHHZFRCI+8sL35qWYOiVI9SO3qs4bNoNE2/zsJk9BZ6AsTkfrgUMsi/cslioKeVJEKxg+THJoem19Jc/OFKD2PUBa1is0HH0mHqCdFvRsN078T5cYGNLX/tLwmhNQZwRU5tylVRS9lKRplYBjUomqi8QUasws0LIHQIkFBU6rixF4ckfXv4TG27awyx9t0j6pmHljVQmToG//lPSoUGCSoYpnzZqOFNZGtVRaNEEoEOWKJ10qQH9g4oD3S/2dh1vfMdIwR0tSFGMW6G/zL637RdVgcJnOYd82BUOqWluLMB9cY6jMv9TIUIdhlHQYmpvbby7HoqQKH6cEvxgOBtyO/y+B566x2DT/agvcV1dcP6yRj8skbuAViHZ6wmVG6qEoPHIziOcNzZoZyv80+vpPcmVElLFHVxotqh4dId4fvNd3AhUH/NZiCqiy717dv1SUZVGYZ5NQPAWxwhuzMAjtpMJlfGxHr0Jq9MbPuh8cQbm9Ml8fuJvDaJXTt++/IliJbt9m31x4Wlv2SrTXIPkbAqX6rYFW1cNRmu62Z4D6kqMMHS3Nq3mEeBKEA2kw8kkfMSw4PRuFGV11lwbAHExP0N3Tfs4JGm21ed9YzlZYW6/RDeKjKOdI0A9sMW4fYaH0uRG9JEOiNkjXhe97vsfR4Pys4+Rr4P8uf5aZeMOaJKFhs75XxKHdeBRx+u3ltJVsQR6+PmLJmvHoDLvpPpkmwpBQD3K4zgA/n9s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com

