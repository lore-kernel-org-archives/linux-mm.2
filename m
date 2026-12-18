Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40B9A606A334
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YGYE1kpO
Received: by kanga.kvack.org (Postfix)
	id 475D66B063C; Fri, 18 Dec 2026 17:24:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 427136B063D; Fri, 18 Dec 2026 17:24:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C6E46B063F; Fri, 18 Dec 2026 17:24:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC7B06B063C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:24:10 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4623580A2A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:24:10 +0000 (UTC)
X-FDA: 85558533060.12.704D619
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3BC091C0015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:24:08 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.s=20260707 header.b=YGYE1kpO;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of slava@dubeyko.com designates 209.85.128.174 as permitted sender) smtp.mailfrom=slava@dubeyko.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797632648;
	b=P/cnWLnZjDrKsKBALsd4V3CBHRfueXi98b3jo0nXSyJugMTxa12HjOAAflsl/xq9nbRZdw
	YmCtD6l+ZWSHN5OMP4JI1rd3Rlzszb/XmuLsUOo3FVR+KGgRfdT/ZTa8uOr4yKKtqj9SEb
	3Wb9lxHx3RHAHucWlRFzSPUe6nce9f0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797632648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
	b=RTWpVMc9Xjb398hlO2OVzfObj5enV8nu9hDAm+2ujXE8gNM0dy7lgjh3uWr+bl6CNnJGM1
	erxs6RyqYtr18/ddkv37kXC2XCviNuEnoAPvtxJnt2l3DOMtj3WeEhstRMea/qqaNsPwf/
	wmNQnscvLaWFtCXczWAZrEKl63GFl1Y=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.s=20260707 header.b=YGYE1kpO;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of slava@dubeyko.com designates 209.85.128.174 as permitted sender) smtp.mailfrom=slava@dubeyko.com
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b51871c5c4so9888987b3.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797632647; x=1798237447; darn=kvack.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=YGYE1kpOFFVC1eV+H6sYn3bE41U4Wa6VRz/7JBrpkbOFHfv3TGO5c8WfwuZkZdjbUH
         go4D4zOYjUrmQSqUdMan5PtFlpKm949jDql8t4FThJ9Dtew9ros5S5plEQb39Ds2UA4d
         N4M54vRiTvj7GIDE3CjIb5wd+7XcEFcV0SGQ0hN+oA999V386BwrT+Km+igLwDSBhyZl
         AQyhr6BwxXEEbopYZoJQ9dZXFdHZIQ6WbfiNxL4GqyXVSF1qc+V1zEatcgv+VsgVTQIm
         noCodVcERKFU7OiKe7NBC3lXvaOVWu4690MJ/2QHVO3hW9IkCwD+qO+MqXAVt0bmvv7i
         lFiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632647; x=1798237447;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=Eyf+8XhDLXJT6s9Fix6DwX1RE1N/hxJLdLjUsKEOjebtXLgfvSHRhQazSgZ22Foc9u
         bvjvvMhxnb3+ZAmtNCPx+S/iHfkSeKQnXKZw4jwz0RtGhkcc6uobRSyDFZCJ2uNdpTHE
         5OkCWyzhmb/5nNoAuqOvP1y8EztGqLTgvPG8rwG0QtdCdXrl4A6Gdyf10d8dDufCb6Ui
         PzwxDDKm7J0PF2ESHpwY2rj/HM2eu2GQcVvw/RYUUb6mew+xyVnZ5zfnatTajtZLzCQA
         gVe19w0l3dKev0i4vEyDxQwE2M9t2Xe33T7cSQ8xQ8qHmwHpts9doPEr30OXPS8/dms2
         VpOA==
X-Forwarded-Encrypted: i=1; AL+hErEKZCGtoDgNJK88IZm0qDGFNH6kpmQdwe8ZxyXcDxFZN0iWMujHNhn9zmSrHAzptfIrMr1HHHDeYA==@kvack.org
X-Gm-Message-State: AB4q+uHdlvTT9x6vC6OhkB/24uolFrhB/jBMhLc1UWUPdg9RXqN7cBXX
	88qt64UClST6b0LKNg8zzlM3/y4XRvbjAAe8lNtvd33WGY3vdZY4vnqBvYXcThf/LHg=
X-Gm-Gg: AZFdTZcMrZmmitxRCXWvJJTlfa4Dfptv7skqe6J8zf06TlJvmvZLbSqd7x4QaQZ9Rlr
	SA0ZlNLA2iCpYfzR1MhdxK0D3KSwpmpIsdOueVNya52O/WxuxIDsdQg2BuWvwkeEMjS0u5ektK9
	lzvetXvkFii1UTgRBrExp5nYyhC/giMNpqd8OlWURQKt5t+a3lIzkrGMWh2D+FuDsKLtwaJVVHK
	0X9Kkvjw607jPWV7H3kX+qwXOXPL/N00L+VcGla2Vfi8w5dpiQcsm9x7bnfead7np7IksM9j3wE
	Y05kSg/MvCICzZILY9MUahg/32YGug/od/dnobqpUmuUYo1VqefasS+1KQZl4JvgApwJTqGecij
	kmgWpsJbxCWsVLT+Meq8YWYthYMKW/xs+VLBhHBMbv9JPpCa5Lvf23C8BjhNDksImd4vGvKnaYs
	dkYdlVPgP/QIY+cBlcqeOvXRgJ4v29zfKpaR7D+6ikrATGEp0gtzVXgxNKjtkhfc1UtALOCAnMq
	1GQvjBpX45EePM0DGR8ToYGIxE1+8ebcMbQ61cAVTwuyNJNHtdtJYTM0Tee04RenO1UZ6BtGq9o
	5W1oSpCILFbbAR5R4IBgO7Y+w+ftdhyQQLFQfwK8Acz4YheDB2WykIRBPmU3junxAldn9yk5bFJ
	KsN4JoWrGQthBNSHfMQ+wBfW894UuWsUuy5PwJwSaRbJ8uMXq27FJScnssFNNQ0RrhwtEU8P2CW
	mlS6MuCLBeVothPPKLJxWCYJzhRgs6zvS/d9U=
X-Received: by 2002:a05:690c:60c6:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b8dcddeae6mr5171997b3.21.1797632647114;
        Fri, 18 Dec 2026 14:24:07 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm786287b3.4.2026.12.18.14.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:24:06 -0800 (PST)
Message-ID: <e19d8f34582cb5f411867ede94c69d117f9a1093.camel@dubeyko.com>
Subject: Re: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page
 offset
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Jan Kara <jack@suse.cz>, 
 Ryusuke Konishi <konishi.ryusuke@gmail.com>, Christian Brauner
 <brauner@kernel.org>, Al Viro	 <viro@zeniv.linux.org.uk>, Matthew Wilcox
 <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 	stable@vger.kernel.org
Date: Fri, 18 Dec 2026 14:24:04 -0800
In-Reply-To: <20261218180946.77-3-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
	 <20261218180946.77-3-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 34eh5j3d7n4mru7dej8944bxej9dfraz
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3BC091C0015
X-HE-Tag: 1797632648-591849
X-HE-Meta: U2FsdGVkX1+V/XKEWpoPEGSi2pwuXBLN/GAbZTBOcZycy051AqkzygvAQFO+7zfpdP+nfO3VV6SEktTFCEY9LtXSGASH2qYmumCklTM0NHFyJnuydU/EI+ELaAEdMAZVy/fp7J0AyFATQA8JD28bZui8DhJOzs1444QNiiy+IAeYtfupa3TaP4wazYUrf0qhYJbGW33LrudW2zig7b/mgoWR8wAqFeLrjeqR4X0z2d34XAxFgDe321S571vkTO7wwGqEihfCfnozDi4uN7u8RRUgVyP7Lm92AbP8H2aukwODHg0sy1AVn/jz8oCQ6brtr0jL8OmoyFK2xsSAd0CHPlq9kDkKNDaN3pvJcXPLn139DuJxxT++eD94BVzYDf5AWsRXB68eiNKSSt3+OK5hUg3+zFe9Z0sgIA84nMeA+YhjcX5+CfO4GmZrCAO0AHu3yC+GVfGPI/DJijfKQBD91UJtEhi2pmCDdI+Gs8UGf7bsM8BphlZO8uz94COwK4zIjNLAlVHplQru01Y9E+lxMBhu160Q1w335d65Mway+90YHrjY50PPDBQ3rF4P8ULsAcR5prM+t0xyxrCZz+7dDEW5/lNS5LeSop7DcL3PLTBOyo8D2YMwi1xp2+TQzTPUHoZGCFAVIZz/fbJ3MbAmNaNIQMTWG5S4N1hEPf/sfRqngEjtbX5kmNg/G9BAOwiQKQu5WWsNhBQVk82Z6ax//rycH8UYKYBuvXz5sLPI/RtuUrZUkuz8O1NZnv95ZM6QkugL/4ECgiAnzQj51M3KREDsyZdysL684l3zug8Wo+ZnzTMFNR3QAfoX3u3lAHdZE9aQOR1xnWXtOyiyF2Gjr+VQB4iN041l6je5zcFwezg2eEYD7CYFscdJ1pYQoWK/NgstqYHDEJgF4/XLpcs7hepAGOulEgTYKhk2rXADg7mcomeNVvzo57IpBnh6ZSMGcgoF7tAwfHRIBdSTZ9/
 VwHxsmRA
 Izu/AnFCDHLUiKG0KfYGefCLPPe/rhKYxcqDPEGTH5WsXsHHBi8YmdoDgkV08apVYnWcYWnxZji2MXUoDuptHRv9bz/gO19kWoo2p0LRPYWA8GQZMwflachrRAzPdOfKGLgcFv3sbSM6ZqvXK/Q4Q9AMBKAQlMNruDMpoAJyPNbt176m4/mhhPYBaZe+bGLIvGnH/knvphWoZq4bTIzInUxM6TnrpRNSqcbkoBEqRNzqrOw3QsW4I4R/hpRIy0GaoAyN4H9dSx7eUEqM+96MILJaxCPVDmmDi2tjRtzboj2Iln4wFvjrh2uhq3la8Kxghj6x2cGx0AI+IAKyq08nsgd/ockxF02JX2nW2iklS72Fh5zWMswLEI7Ykic5JptGPOwANgKvf9hE/dxXoE3cPTCv64QFD5rnuuoOsb2V2+rdZly22CPw05EwQpEECtr6IW/buyDeG5JzSDrpG0O8ej15RmzXMbNdSx0pMoyR9OQj0TK9NwFZxkaaRliyV7JZbSLU1kDKzKE9b3dbRyTp6d/JEiB2l/fBLpB7CVHQylzl7SMbkde0v1KoAqZYsff5nbgWflro2RsNvJVcvtTUGHtHArk0ikjDc1OAuRRM762EaQMhimUYX6A2pVF5LjS0b+7tvy6Wld6OlHLPWXoMQG1N6xo5dqFFEiEfSKEsPjLz9fXEVkvenVGSB1XJth8aG4q2I
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-18 at 21:09 +0300, Nikolai Dokutovich wrote:
> nilfs_last_byte() computes the valid byte count in a directory page
> as:
>=20
> =C2=A0=C2=A0=C2=A0 u64 last_byte =3D inode->i_size;
>=20
> =C2=A0=C2=A0=C2=A0 last_byte -=3D page_nr << PAGE_SHIFT;
>=20
> On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
> truncates modulo 4 GiB before subtracting from 64-bit last_byte.=C2=A0
> This
> becomes reachable for directories of 4 GiB or larger when dir_pages()
> is
> fixed; fix the helper first so bisection never exposes the
> truncation.
>=20
> Cast page_nr to u64 before shifting.
>=20
> nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs
> in
> its error messages, which wraps for pages at or above 4 GiB on 32-bit
> kernels.=C2=A0 Print folio_pos(folio) + offs instead.
>=20
> Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory
> access in nilfs_find_entry()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 10 +++++-----
> =C2=A01 file changed, 5 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..ccbea092be23 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode
> *inode, unsigned long page_nr)
> =C2=A0{
> =C2=A0	u64 last_byte =3D inode->i_size;
> =C2=A0
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	last_byte -=3D (u64)page_nr << PAGE_SHIFT;

This looks good to me.

> =C2=A0	if (last_byte > PAGE_SIZE)
> =C2=A0		last_byte =3D PAGE_SIZE;
> =C2=A0	return last_byte;
> @@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	error =3D "disallowed inode number";
> =C2=A0bad_entry:
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, (folio->index << PAGE_SHIFT)
> + offs,
> +		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%llu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode), rec_len, p->name_len);

folio_pos() returns loff_t, which is a signed long long. Could you use
%lld for it? The value is never negative and W=3D1 doesn't warn, but
%lld matches the type.

> =C2=A0	goto fail;
> =C2=A0Eend:
> =C2=A0	p =3D (struct nilfs_dir_entry *)(kaddr + offs);
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lu, inode=3D%llu",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
> +		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%llu, inode=3D%llu",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode));

Ditto.

Thanks,
Slava.

>=20
> =C2=A0fail:
> =C2=A0	return false;

