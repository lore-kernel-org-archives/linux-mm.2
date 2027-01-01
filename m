Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83099606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 03:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HxhbEZy4
Received: by kanga.kvack.org (Postfix)
	id 169406B05B4; Thu, 31 Dec 2026 22:52:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 119A66B05B5; Thu, 31 Dec 2026 22:52:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F23A76B05B6; Thu, 31 Dec 2026 22:52:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B38F36B05B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 22:52:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D890EC03D2
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 03:52:54 +0000 (UTC)
X-FDA: 85606535868.25.C43D29A
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4CEEEA0008
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 03:52:52 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HxhbEZy4;
	spf=pass (imf25.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798775572;
	b=OQU0RekV23d3us2GGeQ55gu0W0hnF5Ln2jq8Jf3xQF5poPSWJwRh+pzO6GJnVS31en7Yjw
	nBKGgrbeWqdeJhtaOKFS39jUlbdKqs5b7+YFG3/6rBoM1RqvNC2yl1UWxFpGiRZdL7aTw0
	DNQve8LH/9+vfn3udBGaOXmGgobkMjY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798775572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
	b=uSPZ+ysFy+QeLWDzA4V+wxvdMtjwxs3d4/GoLZX55l6WQr65f+5KuSleBOXhkucojqKRUB
	Yhfqo52T3tJClfRigQfyZ6bPwN8lr0tZ+4DpIm1Eqs09aaL66fzoz4M82KPku8awjnBU4y
	4RxgaVhVMwqmsNrIm8uTx6sjSI1WneY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HxhbEZy4;
	spf=pass (imf25.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798775571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
	b=HxhbEZy41/nC5bKp9pBLShZXVWZP00HEMZGVazC78L2dL2bxRJjzJADM3hkXPKisrLkfLh
	qjY7dv7/XEmsPHZv0+4Yvx6ucXZFY+9kGJA0VPaEBcTi7RpejwmQyHQOTXPVpvZoHKIfeN
	4w03JCiktPEwR7phLwLFML6YDFqZMT4=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-Vu0qoHThMy2TBwrtEWJWVQ-1; Fri, 1 Jan 2027 03:52:49 +0000
X-MC-Unique: Vu0qoHThMy2TBwrtEWJWVQ-1
X-Mimecast-MFC-AGG-ID: Vu0qoHThMy2TBwrtEWJWVQ_1798775568
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce4300c33eeso4050854a12.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:52:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775568; x=1799380368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
        b=P0zahMKw2SLHn3QKu0LTFN2gXtaBDkD4jn5MSNKEygk7AH+KVFeCS27pm8Go8wCPFX
         UULdj+3LKA6JG2ysslMx0FJDxmZJFU9ohhPVp4y08g7Ef+KfSpt68XqgF6d/5IWFNf8w
         cgbwtDm2820NYWKGFRFb/NbWQpwEVXcqb/A3DvvxYEft8qHA/kl5wFXpdQkjKiRkXVPw
         d/E/11i2D7qAEH9iiOk7Gz6dg4c7UTflWK0spYLG4lJ+Fd2NsTFA4Vxqj6ENJrglli9D
         ENzrri6ybbU3A6aFcG6Om4qo6vs4Yt0rOww5vKhm2EQh1MfJ5DA0FzaYkZcJZnYFo4Y0
         aDrg==
X-Forwarded-Encrypted: i=1; AL+hErEPWOduE3kIvaBhAqSbB2tfq/++OcGFHTi54EvU0LfhEkmfPFp4hdM9V2lRi5UV8W6nj93oXtL/nA==@kvack.org
X-Gm-Message-State: AB4q+uEO7IUXFYt3VYlEfX5u056eY4WCdvqQHXbLydaTdokjN6fZt952
	/KwNdeFyGYo+9hbJHQq9RAS4QCRGiI1wZF6M2RWfmkm+xoFPOz4qH8Od9MKNSVI96RT+dMFtT9S
	xRTaAefRa8Ed8fAKA0i3MMHkH1P77msNEITGL7CzqoPLePGONsSAi
X-Gm-Gg: AZFdTZf0AddA/cr9QLhYUXsvP068/G5ooprTGXCNgLg3y3HLx3D6cy+8GoFjkfOGXwY
	3XF+Xvta2jGX11y60dTMA7fspynM2k76AqxZJAyvlk1SXdEOOYUuAyC0KEFDQsGPlhY4VdP4IeV
	HHhHFH+BWDC2nYKaTR0Q9ZDB1Ou93kAwx1XmZT4VSlveteJLmvAQUoA9WDJW12Mi2aBem9MPIYv
	SmI1UGdsUTwtsZ9SsP0eFTABt5a53C8Vv6KUUXvIWqZHY+0pAQzdyOl32OznIPFpbqofBj/m8to
	nTK1MZK0II3cwJnwQzamFCkzK1ZsCMTdt7mUQtv0aENbDS0sg4rsA1M/sq/RMCj5SZpOAE0h0X8
	D0+bSwyHZx/JPS7tyd725vrB5R67rpvxOWI4Sc5+iYZzToOyXQZ4JyRMS8cfHZJzAAtAKfYEMoA
	tEAPEwQFgyxBuF2qfv4iDyqTfdVWV/hNPxIyLoc/hzdWQJjCkv1P1LFg==
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556695b3a.10.1798775568425;
        Thu, 31 Dec 2026 19:52:48 -0800 (PST)
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556678b3a.10.1798775567964;
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm27507499b3a.41.2026.12.31.19.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Message-ID: <b3f4cc42-1452-4025-84e2-ee3bcce59b6a@redhat.com>
Date: Fri, 1 Jan 2027 09:22:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: IFi18RqmNmGxBMZsmT8fXNQSn9QP8qVWxd_uF0Fu0aM_1798775568
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4CEEEA0008
X-Rspam-User:
X-Stat-Signature: kib1c5t8cfiaaakfsu68c3oqarbc51e1
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798775572-373567
X-HE-Meta: U2FsdGVkX1+rf9GGA5NaDQeBUUjeDtdL1L+H+DWhDrH4yaAeKJaWumzAqBZnIX3HuAbe+WY6WgG8X1WlE1dKOxmMU575zYWdZNjfpGcVlSm2CUWNVJQpwUFd4RitfKfKgH94fTsMlWF+TTaAKNabTl+ev/owXTMIpd+QwRm1LulCzpwwqzz7mbA4WiBlignSxnioeAoBwSvG5PTcKPLTyjUqve4pV1nTieZZtNrtr7cLFyKkzgRCJIzQPJxwlBuDZ+NxTZq+7rHslTjUO+5z+LccN2kkK/n/hvpMxH07yq3e0GPEvEIhPuRHK050f9sCDmjAMDkWo/d3/HXk9QpN2Y25GWmhnCTG22OOGTuK/RZhXhbd/G6zVgYgQ4JMzkzBNWSpK+rTV2W8bHdLlV85Rv0r9hsCdg7AFKTUhtt43HUDnvga8UaUUx0RuQxestt0KU8eG7m9jI0s4zDnE+iTVYrkDJI6Lzi424aHASjcwVKMoi+rsKP0DcpP7FOP64kz7wPSkac5Ydcfh++VbWvWfdHMlKgqW37frih8snppaBmVlSgLAedRPj1tBKj6NYLug8JAgL9tqGHNLc9y9S8mOieRSMjgEEkEuE5WMT0qaBVYbvElS+vIvUcv/Tl9QGcq4HKjzUdfVXqQ16/1UnhEK5Y84NNFrNeQH+ABCdqXoALnpaTF9VhwPpDwtak5rbCU4kb8jdAp+KlPnx0pJTwewBdSJ5UaMMvOE45GLODjJQ2nUjTXbcucpMELn5+QcQZAVfIf3s31Ky0m4ZG5v4OsaFqE4kaOsMefCdTxPekOQrivy0JmPfWULAkyF/RlkEHIQ/kqS6RsSKsl0ZE4gwgIjRzstuAdqSrEZ2X6hUoJbjEtIj9js5y8xyeBkPUNPuKOANjyMNhBp5p48QP1codTiji62jjy0MYKBdWrDRvotCY2zqPR6VHWiT6NbT2JIHvKejolYAb/ItAZdEPBRWK
 y6mJeMPl
 twfkZSr4IUfplMiuKoEa40xzcEdc5ktwEJeArvSwT7sPnBmnbTnLLfXq47rJPBG1GETARjTdyw1KqdjggaPGp5tFRVLWLEWAQLWKd2dPvDdNx7M0uS+efj7+1Cye/hJBPty15qpFo17IzmAdB+dOzGNOnR7TI5iQU97+TqkJG2cUSry6aRufYUyO/NiF/bgnxBe4dRKrU0ckMuOx5hEKZGlZwhwaD4jN3JqUSBK0TxtnW1cUXxerv/o0pcnfTJYjZnYnezxY3LQXJgrwkQqNGq7erdNN1xth44Wjz/x1Bt12UkgB7kI4widEW5cG7lqvs/stisDY/0V6rZw+mObOLAlYQkdoXCawMh8ulcZWAhnp0P1kjk4G8VXSvkF0sWhPxVD7vpuf6nVJvZz6d1ELKauxjRsyMfKtx8GJfsObfihp7dLceeQiPqF245S3Dl06xB9ndbaGFwb3QV1MoING6qRPvy3DdvrIeFx3oO5ASuyeMGoThari3gTdQpLCt0iVqhCyd6V6rJ4ipXr4/fDdbQ7UgfZn1tdpvDQIgmLTCvz7/TFyf7+zr7XDgAA6VqmJ5fIjdZxG2cgsznEBuL8JO6ubBG/AOPoBc3cgDAvAsHUckxT6KnzOavIXtzFmgB96vsFdFh00Vp3Vw/Hqr08HkzVnh4eSbbx0kcxOGwrLiudPfbM8r+bEEOxFhwKsjE9o3rBbn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  drivers/of/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..e6ccc66df002 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
>  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
>  {
>  	int ret = 0;
> -#ifdef CONFIG_KEXEC_HANDOVER
>  	phys_addr_t fdt_mem = 0;
>  	phys_addr_t fdt_len = 0;
>  	phys_addr_t bootmem_arr = 0;
phys_addr_t fdt_mem/fdt_len/bootmem_arr/bootmem_len are now
unconditionally declared, but with CONFIG_KEXEC_HANDOVER=n the
function returns early after fdt_delprop() without using them.
This triggers -Wunused-variable and wastes stack previously
elided by #ifdef. Move declarations after the IS_ENABLED() check
or add __maybe_unused.

> @@ -271,6 +270,9 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	if (ret && ret != -FDT_ERR_NOTFOUND)
>  		return ret;
>  
> +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER))
> +		return 0;
> +
>  	if (!image->kho.fdt || !image->kho.bootmem)
>  		return 0;
>  
> @@ -288,7 +290,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
>  				       bootmem_arr, bootmem_len);
>  
> -#endif /* CONFIG_KEXEC_HANDOVER */
>  	return ret;
>  }
>  

-- 
Regards,
Mukesh Pilaniya


