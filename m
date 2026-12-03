Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A405606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JhkGJT3W
Received: by kanga.kvack.org (Postfix)
	id DB4326B05C1; Thu,  3 Dec 2026 07:45:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8BC26B05C2; Thu,  3 Dec 2026 07:45:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA3986B05C3; Thu,  3 Dec 2026 07:45:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A80E76B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:45:53 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4154740624
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:45:53 +0000 (UTC)
X-FDA: 85502643786.17.7771B93
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4148314000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:45:49 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JhkGJT3W;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf26.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.45 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796301951;
	b=HgD+Gh7mhn8hTB6D1V2m2P4bNPFm9q/WZjUfL0rrFVTZEClfhdBsHFQKzrbQ3JmTbvACiy
	FsGBfRcZr2H9gnDXYFIeNQ8oTVPAZPdi9fIWO9oGhG+vsnyaqBJxYfTxV1+cPSmaD5cT/y
	idxVNd+WSDiVV2G/qNBR4KwEDkCMdsQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
	b=KLLkd0DACgfqjlJQhuGjRecg8FWvumhjG/ieuJCXnZiy6E3sYbzjhIBueOynzenTfjfZqY
	9OwfIsff9Y4ISpZOEGmTqNN9sv7pglr3o9n1N30qUqquV/iVvZuaRogQZQKBwPf9UHMzP1
	ApQ64FG1U/bvgU/86ionwPjv7RAXY+M=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JhkGJT3W;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf26.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.161.45 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-716b58a4365so7984407eaf.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 04:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301948; cv=none;
        d=google.com; s=arc-20260327;
        b=bSLkj/mds+U7aIjkgadphT6GhaXAw8dVGo7DrYXEg5nsAthhTztbFMtwtLr129flv7
         2gi4eED8qoQoqEcLSAE5DHlhATPZW9Vx0Sphzw0MNURnuNiKGxo34tA+ZM1DNC30xUu/
         ppplqQjvqsFXB3TeEN9IozdTCyzg1tOjgqmwYSXUUnh5TGMFFx4p9l0tnYjB+Jg90qF5
         ERA6pYvEv9UwLrBqrfANc0Deqvl+jml2g0CAFyiVMBaM4SpRCPFXtTSC1Iqr/25yJXvO
         PoTPQTrbQmxbN2ncmDbxutGuJ5aQHjCXOMjJqdP34APOwJRCXLWVJuDR8EEJ3CzFjD0V
         xtjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        fh=nf36e4vaRBTJgTXRg9gyvh+SZ+P6IHklt6LtW7+FZIw=;
        b=cwk6AYOUH8bQHuuQFsKYGBFt4eQIxWoSm147QXrxfcMKWsxSBIHXMfvwGENkjm0Yj1
         GW8Xr1kjXprGaBAQIA25PyX0plGVhOTYRlrSsmTaQewNOFFhcPP1VNmX+D6kMYxJ8rz3
         id8oxoWIqCD08pM1FauTU6oGV9bzIWTVY6UwOqMtvbpJuZrm3t/fPl/yheRKkEx8rbbQ
         6t4FuMgQyxNh/mzKXLHEmVo89EKz6WDOXrrawmKEgNFLnqtL/JqTga5boLVO7jxr0CHt
         UIDxkGum1ElvQde/J5GsdObx8boeCbAY1fbDAAHq1s7qCTyIfPwPIWq9ido8yt93ckwD
         +obg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301948; x=1796906748; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=JhkGJT3W2e5wh58L0xCyvjGKpE7JQtGNqT7btEshMSX96WDwtWLfAfSK7CN/AX6Qr7
         cDKwbm33Dr/yURW8Yp2kg+5YjI8TaNE+9Tvabq/bPS0cTJL0h0ik9tqzvLAXcISTOUgP
         B3Yui9rUuli55eXsGg65VzEhEYW6cp4DOjqp9CXwpB1sqn+KaMxLMg/Ohnp6t9LZOzDd
         W+WCGy8km8z7FaxFq4flFhk/hiuGc4eOi+7YPktqKmHtGw40AymkSXfuIenb5inJfbXW
         b5LXz1AlC7czIk6w8Zlb3LzM51C5QxInsUAa6Yj9jJUXfF05zMVSuISS7QFuhU2KIxbP
         oC3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301948; x=1796906748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=Z26nFN96Q7erceChotrAaMihV9vLCoudnNTFdL5VQa2U0CW/xsg+Yi826AVhopyyoY
         is2NQGhD4Yk7JISSkP7Vgu3nwCXNM8YJFdeKxBQKso3tX6pQv4bobaycqc7azPXaeEyl
         yitWOMUzPJuQsJPmdK+LbW4cO77OlpMkrOBQtB7LJmy/g2yqG4K4JN+X9PbYw/bDSvZN
         9QZbb18BWZ6NvPJL4e7IUhS8Uf2dpeCLnktNslfg1MvQCPcQz7m/NpJUpQACcWKy7mb/
         EfVK1Z2pCfD+xcA6oOuzyJxZvMXnQhhJVr6FtneUbBgXXFAKnNqSbEYMpcs8eS9k/w1Y
         z/kQ==
X-Forwarded-Encrypted: i=1; AL+hErFpYUVycG53Ev/BdZPI2Bb3TVJZJWvxKinb7ISZweAahuiyv97a9fPSmGUbx7GFVv3DLved13pSFg==@kvack.org
X-Gm-Message-State: APuU4Z9z3XhUof88C8agepzNFXV6Qs4cMST3wyUwAEbepuuvxU2yQBzi
	qYlgRhFefIbAAa4gKHxKhbdpTuuHtPfvnMPr6aRROEfF/zOqkQ9iAt/4Y11cx0fJp1CB/50T2b0
	VUdi5srchLKv8HOP2YAagG2tlkaabijMzZTR6XJ4Tvw==
X-Gm-Gg: AZFdTZdNrYJEQ97xSEU6jp7ytPBgnXg95wsKDdoodTq6MV/F+BeMLHK2cCVSQPyqO0L
	XzsayLZiLSdMHh6kYEMo44hm1Pj6cWyRX/P9o7C5qLcHUzjvKLTCfQtiPU+QVw1K01xyCLV6Ln8
	Mb3qCpUeW13zFWR8FCah+V08i7PzHR3DlRY5g1vMs5LJ3mj3txZDrfx9Z4dwdz6s2hAMEHCiFL5
	D6lXoMpS9bIUVvEfRBOv2+gB3YOIX3X2IWm28nmYrthFgJ9isLsFhHjVVE9YjJGFvJnxjfn+WcL
	w+CgIrcHOpyzUsuZ/pPn2AWvexgCPKDEY/4cJ8Hxx708G8gXwc7Dh17VU/RRXp9BKFj5YVFmqZv
	RPb9iRKaXXXByHx1LuIf9XF5YjQOTAie4w3lR5uQPnWVv
X-Received: by 2002:a05:6820:3284:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-71b39404b4dmr33133352eaf.14.1796301948128; Thu, 03 Dec 2026
 04:45:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-6-cuiyunhui@bytedance.com> <20261112120928.24145d44@pumpkin>
In-Reply-To: <20261112120928.24145d44@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:45:32 +0800
X-Gm-Features: Aa3M54plKhhYTVJv5jmYIaYHbKPbZrSy2_OlDe_1GLCODGHVOQ5_d20XSOtwK04
Message-ID: <CAEEQ3w=cKqHnV_dntSLMMBBhB-n88YwmybK-KMFx17JNbBhUrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 5/9] riscv: implement preemptible
 this_cpu add_return operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: b8q4mxm9y8yc4zafe7dtqmdkn5x1eme1
X-Rspamd-Queue-Id: 4148314000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796301949-227109
X-HE-Meta: U2FsdGVkX18YCdfwPnrCmlz2i9EsgzN9NKbUbqBI/8YfoG9+G16/FqbK17I1Uj5qg6yvUW4yH9e2cZv4ppfIB5o6uKLd9IOmIbE18SMVjhdHdhuGGg/B/gv0FqvJwgmN5TE1dwhtnUY6hmzqNqD8Y6upRcTfPkT1FZARvAYdgehsU8kfxbuIOGd5GPucTSyE80SN0zlH4e8z3odPw4eOP4PupG6Sq4lM0rUxcRC2Ofm1HiwHC+zPjdOMyq2DbXpLm6Zxu5vWn9KM68RAD+Old61e/97hZUqR6veNHD3mLGblz5/z/C+cZhzVbemcnMY2DrbLRF/K3k+o4J6iQoLsUGd+2hCq3jC0FG5KTLTYBy2sRVnb2VpJDCdJ8uS3P/vrZzIZJfUxeLivmbSe5WiMZKNQhAXlClFbMDPE12kHEVWWMrhDLr638L4DOuzgY2glyQGy2WvJ3VipaY1OLDn7i9a1IeFpJBQNc08jiItRIc7xKBTJHUBdNVxMLIhM+HZkB/gAaYLVvTbGSMfzjwMLfInnF9F5gP7KfeUaUVHGh5DFApmo4FhOotukkw//13GxAeagUrTDbAPArxRzVdXhdNoIU2hpnvnBFaZDo2xaBP3fFbwO+1jlv+oUT5BfF3mbz2Youa2dmKcoAiHeug+cfjiypRhjSD7a12hqQnKssO78bL+RKvvnd9ZO6HKYFw4riJmmxAaQE9OiN/1wu/B65Ht2fyYhsZpVMdvS0Kb8njzmVKlPlJhtQSAc4sgjZNG3gRKSB7yHwM9VQpwGmF2eO+XG5NJQdPTCL8yavMHee7gfpRonNsm0Rr9dKRzWZw1ajgdYpT5iiZe283ncdkQB5TK8X7Wnm57k1GrYJfzSOyBBVwjbLF02QVvzyaKDrv7n30uPX1awvUy1CB/tlA9E/DE/tBHGv9Laej9w2Tm2KS1Ln/PKIfKgnKaPv+HsdELFicKnfLrdhrqU/n+nSxP
 8QOI6+TJ
 4HoDNZHbxIcApE511bUzjuk/GJtYKtBjlRUmB0d7zcUNSaK4D7WLYMEGXT06eN+exN5y0JQZYLQbdG/LR31yAWv4rAQuysAad51JVlA5Pj2cLmvzrcmhx0GUTVUh6LGS7e23M1180ZmvzpTJ7UHqU1leF6Rcn6mTpt46vM/4KRS6ICy9/OyKJjlkIM8/m9s/SzjudpCdl+T8eV3b1J56SycDdVtCF6W1CnSZoG4ujU//9qQm9gXZ3cYcDzWtVxpuKxUZPMCw+dE+ykE47T9at0TVgfSqkeUjcI+CI7ymiNBXQbsuNNf/PESNHB5xnp8u9+He66P2puip1Ob1f9tuQYxQMpK9058C56Y/rEwlq0S2M4SAvPSVkJ9M9xZQso6xhKQ5gHPR+OSZBZ9ak4F2LTCvVFumy+bvusqahX8qR1N0CzFIayWZ1T0Zss2n8eyhJMUNhubxT+VlVYxmFUyljc1EZFunyMfsNB01BCv0vJFWvC00TkEhiyMe/TsYBzo+jN1GD5YgYzeAm4bV3K5o6zpEJuEYCmJuH/o4nDsaGv2cPKx8YUCGlqIeW9QO+bInUFzVG8fwV/emg6QHan57oF/n05zGCCtwdsWxY6Nrny3tX6MXqxtSp8SDoo0mkIrsAvem2/mTyS+q3aHyzCX73dNjidEOSMsxI94iiGECLES+eTJ1T1uCV8gkf4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Thu, Nov 12, 2026 at 8:09=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:45 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > Apply the recoverable per-CPU address handling to add-return operations=
.
> >
> > Native-width AMOs return the old value, so derive the new value require=
d
> > by the percpu API from the operand. Use Zabha for subword operations wh=
en
> > available, or a masked LR/SC sequence that returns the updated field.
>
> I can't help feeling that some of this code is the same as that for
> normal atomic accesses.
> Can they me merged?

In next version, this_cpu_add() and this_cpu_add_return() share the same
implementation, and exchange reuses the common AMO helper where
available. The exchange LR/SC fallback and the compare-exchange
sequences stay separate.

Thanks,
Yunhui

>
> David

