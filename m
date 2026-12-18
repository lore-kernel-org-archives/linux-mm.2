Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0296606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Q+5b8EMN
Received: by kanga.kvack.org (Postfix)
	id B9B926B05C0; Fri, 18 Dec 2026 16:29:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B73276B05C2; Fri, 18 Dec 2026 16:29:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAF696B05C3; Fri, 18 Dec 2026 16:29:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 86BED6B05C0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:29:59 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 098C1A87AC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:29:59 +0000 (UTC)
X-FDA: 85558396518.16.561788E
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf11.hostedemail.com (Postfix) with ESMTP id CA0AE4000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:29:56 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=Q+5b8EMN;
	spf=pass (imf11.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.47 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797629397;
	b=xTY6QHL19swdgko+/4xiwruHnEE1pqLME+j6PE1dhF9D1gQSh5DsyEoGX7bIEGx6QJ6omY
	272sF8KHn0zrbNQyE7O1JWwNoHbNIVUOBYnaTdGLZFTyOoNYYft7qtrzY3hdkvxkrRznS4
	KVHMsw0vuUzDdRdbwA7lgJosOEl4ZaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797629397;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=OrpC6u5SYT+a3uypl0Lklukm9fl4WflZo9wFIb3w7niHNXx8jBeqmSiJ44gHQT6t+J1dnD
	ZDQRiTiHyq6B3BGO5VFPWC3WANBdMpp+qCLbPh+6k0kZvVYQkQk0w8Eq4/pUuO+DLaGjO6
	+XcU1wxEAj2GT/dyaIkpQvtHF1bnVrU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=Q+5b8EMN;
	spf=pass (imf11.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.47 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org;
	dmarc=none
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552e47aa3so341674266b.3
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629395; x=1798234195; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=Q+5b8EMNujSvRcve7BBJFwwlk8nwl9A68SBbywK4S2WMZ4XtoXRmqutsr6ZKpsQ8Zs
         vN74beJYbOT7ci+drlF8yw4o0DsLTx8x9DFIx5LADvdQ2qz6LMJTvC1RxEIv3Nu9bLiR
         EPabTxk+M3T0WRqv99GmMVijk9INqnTUkrO9k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629395; x=1798234195;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=F9UeLpoGNJHM+xr/R0Jzugd5JVc4zoEkVEpnGhIOCKzJwwbVxSDcCl/Hh3fObnwXzl
         3iiML2VscLthpdHjJH9F3XSeMsCsqp/nEHukmfrPx+pzNg8sqMGc0ZcqEvcv8VTVU+Xv
         9Iyd605GPLsKDEQOKwyRmKUfCLoQ+aTvcBPbrFcPWQFwGPj+L51oE3uERW8UilD9two4
         z0qzxnf36LBpEP000AYwAdUlLCn8zbxJgoufipljZPwsH0HRtiS41KHOS6A9fFcfPSMV
         V5YMZyQzT8+cEvc351OSOHroOWj1EF/X6jqmve3ARro4JAtLCN92Gk1gbc9p0ZZzZzYo
         L2PQ==
X-Forwarded-Encrypted: i=1; AL+hErGD6ZKc8AVxvQPDFuf75lxQ+av8u0Grpw0aM4dLqLn2HiVdVcAXkdmH4LZuCeaWtb9kUzlEm261Ug==@kvack.org
X-Gm-Message-State: AB4q+uE428eKGj7N5qZYsqkgXdY4vf6hZx8ZDye3cwVmXHyXIt5RbDx0
	pW3ddZAX/YrPRKbASPy4w0sFA9J7V0gLc7+coDEzcUvVQYiR6WqylVIQaq/Irk09/VGjlCyZXOF
	1sXxnFsxw7w==
X-Gm-Gg: AZFdTZcOsknqkvDYS3EM0BhujSt1Id5VuAx6PNV3c0dC6GksZkJ+MmywGEHEuwPx3Pk
	uSuneK6Iahbw+sw+fUN2AQOpgr7phzmt6OurLouTBIc7Lv0VzrVJo+zjHwdQFHCfdS26dIy+HWw
	aotls7b3Q7T9nyEPNUu0YrALt7voxBF03ycr3XMyrtnq002VdFq4Xxb6nxMrj2TndhvpEg7NyIK
	8fWf1WCzW8stxjBQz95Q9glmODm1UNAEHCflVB/i1ZH6dNR5F/59U4n5hYoaEgyXQuLG4RU4kSj
	O6PumxUx9+H7Kzgo9gOu4DWPU/xBMCuvq18VIFPEI0yF2RmaPaytssz4AS8v84eS6olMsF4Gm9Q
	9IWD9Ns9MuIM8scjSG5ZJ1YABXsFMSlHgckTDMoeFh92NMCTuKdm2tgiwhLLKiHiZZFLMvZr6Hp
	EUU5qu+xMcNUc0TgA3rkzr/Ex9GPRBFPyXfKMd2R2+PquHQQRCfUgK0rBLvaie5RB5pTdbW2H40
	0oPdBjQLgpon2Vx1ezA1plopqpnBwInEz5CWel2Sxn+MhADEIhizCdQuc4kAH44tR3qmMT00Byl
	zTaGkp3tjeailJrKsxp1G2uc6oRWSvv1z0Adgne3QJDHQupIr5JYVmiTAv3SK3xfyMRev0GLGyk
	jrmJUu8lvzdEq28aWzWw9WG3B37a4oHYjhi5STn9Ui9PqXw==
X-Received: by 2002:a17:907:b40e:b0:c56:7aa7:b4ba with SMTP id a640c23a62f3a-c56bf43d0b2mr293721566b.6.1797629395089;
        Fri, 18 Dec 2026 13:29:55 -0800 (PST)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com. [209.85.221.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f16e7asm286851866b.86.2026.12.18.13.29.54
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:29:54 -0800 (PST)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1275483f8f.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:29:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFb5XmhUyusLbIxo+zxhCxbK9y5Be3oddL4gs9vOnCvEoOwIdFDelXGRaPnqRW0E1hbniFc34AlBg==@kvack.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CA0AE4000D
X-Rspam-User:
X-Stat-Signature: mm7hchj6edpbrqu6f34hihuugr9tdg4b
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797629396-306820
X-HE-Meta: U2FsdGVkX1/KhKnDKvgNrWCyfoIA24Y0ltp2WO7W4hRbf1Vc/PIeN+oVRl85wA3KbCVjnTxZLdZ7HzXGaSpthX5lj2YQ3zLkVFzSZP4cM759n9hgg7GV+gm/apgcUmENXtrKh3KImzh9VPo5HsBhZ5kpnFsl2l69xdTZZXHOF1h4CUiPdSrqOPAfhwy3Vk4eqAwy2xy5ev8PGLFuR3cCQtsqwaE9mVT9fk/cIVjJypTq8tN+BTlBE2G4Vh2hu6VgEvcQkQWdOPWdTOKi8pnPUNlaKetkjQSrOpj0YPgwb2BLAAGZMxnHL+MOVSjzTBmQ2yJPwDqfwQoBV9WAKXguNYQS69rT5VzVz6ORGH+kxAXUzeLt1hWoipPwtv69FKS16L/+WbqMBWrt1oAhWb5Zb2ZUnbfANegU6vKAljswpCzIrQj3DnRgbIkNf4OcluwvWMLcJEA2zFpaA88s2eqTnFXoJSblMV99lHEsy/ODCeworN1lplrFVLmSY8KJzxjQVQRPv/TlHzQkcpUVQl/BB6g5G+fv2U142eWG1mzSzZYiHj68H/9C42mYTX9E9JUSvc4s7I7WBE7stjPkRLrC8xkV3pq6eulJCAxpNq+fwW8apnpO8EfIteYbcb0EPtj0zl0J11JfrZ/xnbc57m9ikFqbcEK4C0D7+pOa1vrV21au2AvYhqOd82jOlZPruO9HudBDDlOFDuwofiFzbj/6VfHkCPUkM9FE5jalqGOFQ7pR7LUTV9G4j58gWioWKL5RqBCeiBNQ78Ie7hxxjQw4RPS1GwFaHIHHjcfS4sSgdK0q2JQhZ5eqjBiS+2R1+llpwGgN4VIw7CtBk4KrZYYxBr8/YrGjYnrkp/qoz8DZIho2bP32I8cVulWzCqhBheym9fx0RLtYJEjazMfYNwQhPTwO94PeXaey/HB4yLBLb32k438oQyENkgdfgligfqtuNrhIv0QtSEwOKT0/qvY
 fBakXHf2
 0QqsKoYDmDkYi6j3+9ld90OL0k7LrK6YGOIR/G3btv8yrP4n56vENQnC3tPfkDESWVat2j44qUufgmz+IZgZuyV72o3kW4yxq+y5lpItqOEQQe7C+ClH953Gup9i13Oz3LS3kPEO8KyTiwBs3ANBiUWhi3ZWrdC4rGeptHRbLGZ2Arj8d19qFk53+gTftFxVb9rv0BLmyD+kcRhfr7bPdCYM1giO0MOOcKUc8Q+eFyA60O3F4Kw3rkUMXP0XGpl8LpBgn8rQHL0Wsk079nbzEPNPV+YuMcugfwz4sGEYpb5YIvhRTvMwyTxNuisrEle0wM52pTcG0UPgVTmF391ck+IUhKdKZebefjW+NAkCUXGOTFzKCodS84s29AJJlXnuCJQYpXc2yOUJQCoiadeBfLJW6CMksM/4Vjna9i4+eN3rgM/3WBqdvKB4vkrIJ6lgsEv/NqaVqAPGnUCKrISyeiocn+7xyLMcJUiS+H2ujU9J2TXtQufTebHSBVNGYUjIM/UClBaa0WZp+BJqhZgGApxO0vEfEU6jSWSpDqVrOp++Eyr/5Gt79lJAilW90SrClvsrB3McV9itptSU8QlBIeLjnosMf+o6eUdiQZZL2q5+M6DWXDc0skNk8N0i97EXf8khZJRj7VOteJkGkx69BLzq49WAgBl1v0P5e4hqm3nVlCEhfsM+rv6oNsmKeJomgyD/QyvO+iJPNbIm9yafREh0GWAyIM9cusk/D3H20liFNZisHIrczwJQlaYoDYl9KS5AvoiUyYus+OOkk5R7EiIYVDpu2jahRzapBLoMxm+k/jQRUwcAbjWckRbkAeEhVyotbNhTATJ/Ie0Mgkjqx+BGZcvdw7CcEoN56ANYs0B0oFBGWmTujA2Bow3bvnfnfnIo1tFte7XtON9wsfaHmN+pOplt69VuLX665
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus

