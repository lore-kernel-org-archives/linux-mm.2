Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B420606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 16:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bFbP8PIE
Received: by kanga.kvack.org (Postfix)
	id 78D6F6B05B3; Wed, 30 Dec 2026 11:02:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73F046B05B6; Wed, 30 Dec 2026 11:02:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 657E86B05B7; Wed, 30 Dec 2026 11:02:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A4CB26B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:02:56 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 18283120C4A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:02:56 +0000 (UTC)
X-FDA: 85601117952.10.61402FD
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf28.hostedemail.com (Postfix) with ESMTP id 05E02C0022
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:02:53 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=bFbP8PIE;
	spf=pass (imf28.hostedemail.com: domain of petr.pavlu@suse.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=petr.pavlu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798646574;
	b=WZc7HEVNi0G9nki4f7TjK6EtN00hKbnq2fwxLfHP81VTt4RrRBYVPYZGhLXjFXYMgPgj4M
	7hoN4F/CwoXesIImMCCQOZfLGfSV7v5CRoVJhQktBQKUmJIqRRWn7uBHjro1Zo8oi/gawD
	bqfDLwVyfAGiuS5FrXRalILV3f8ou24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798646574;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
	b=rNbPojQXsEkbjU0SODcf09uDcIX3ZTTrVCRJoLCUyRyIF6BDzv/+1mfPgdIsmsUA/2u/zN
	OWGaXKLkhsAe/10jaFqbEUrm8JBzJd1pIOladDBYplJqDuxIju30jzyhvw8xbmCHdbF8Vx
	I5PRtjR2AccEj1nCejril86ZhpdZ8mg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=bFbP8PIE;
	spf=pass (imf28.hostedemail.com: domain of petr.pavlu@suse.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=petr.pavlu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1592675f8f.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798646572; x=1799251372; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=bFbP8PIE70V57FOyzHb4rOeGsQ0MOzgrruoUIN+i8lVWpzr73pUoIdOs3hxiyzTG9D
         YaPxZEnjbobLLVy+mic3qqTJODh4vYpskJYmcfTPCGX4CNjwRjxQZZoNKLK47N3Inh9K
         UxTvV0Nd8rQ+75c5B00N0f/cRV4wlyxl4OTWjJlQ7LjTCzzUYLeevPJOv4t+G/HZ3PIT
         Ix8XjM81DZHDlvWaW2LFkG0eTadApHPKb4EpGPqxCawYDmzgwy4IaSgK+87UE4J6Bw43
         lLXuOvQ7e+1G/81sqEhjvvk/kzzryrqanEMI167FBYr1TLxa9Rk5m4DuvoZjElAhyqtK
         rpjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646572; x=1799251372;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=QY7dooeUKGyDIgojg+OeFB0Rr0InavMvFxMi9dgalcqVrXFhW+yfZm/fnuEu3AI40s
         wbGjm5gv0CSskV7cOJAvyb9m/kNB+I1BV6h1blUO/SeC/xKr9BduwBv9Cy6wg6mbyQ88
         c57M7M48Y/wZy5dNEAedpWto1o83nJH7WvMIb6TmVhy9XL4Dh5c9Yraq1BHWVM2WIDDJ
         s3jEXi3J8Ca8BMusJMtwGCF3xqcJEbc20xlF1o6moy2DyXVfXDWzW7B8cjkPl9fhFlUZ
         tChRBxvd1ejRQhAHfXlHBECjRuKXw7Z9ejk9lLP7j3jrjLvU3yDEj+i8I6GSncQw+Cyf
         bf7A==
X-Forwarded-Encrypted: i=1; AL+hErE7Oqw9slp5ZkQIwXgke3nfid6k3eXLDiEGws919VOn418BtC9PkKcveV3s6Dx2nDJQusZojlX0tA==@kvack.org
X-Gm-Message-State: AB4q+uEhKaSRRFbkHTaH/13+VVc7Np6E9nXtbXN7I9gacWqV2xZVTW0h
	GnvCR6/79vD/yb8v2GXPNs74AjzQzr3HpdJzuwlNwbSeHlLZPrTnIdH7LbaM6glHYMA=
X-Gm-Gg: AZFdTZeU0Jhc06ShL2kGcDtYoIarVQNzSqMVRq5IG6Bna8d1YkOo7Cia4dB1XA0nxfu
	gsWO82X5Sn5wpWfaCW0ULXsnzGffGQnJtgUmqLBo4eULIJ2eN3FeIoLf+vZO/lzkGukuAvvnSHr
	sLdRaLZDS8xgKSN6xrGkHLfBRY+uwp128n7quZ7TOrARBYccbzLg80+/RWNALY5YG7Zkn7jBoYx
	8A9RXA7VYQA1BJjQUSUBKJKAZ3a1007wD/AF3dburJ/sXvYhseGNR87I5J/ZeIBSqNMiz7TaxVn
	ROuBwYDRcMTDXS3oA5V9l6qXJEWkLXZFELkOQnBPwyl20kn3sZRD612zh6ZElIDxaQr+dxNqhK9
	wMFjtaAtUkWDylnLVx8w+GhBb4uUwIFp1qVUcQawirL6+zZejCcFn4vJbWrHyIRgKbYgmkzE+Mv
	rSPN0JLpBiUDx6Sbm55Mhn8U6iXCNuHjakbCM9PiB/Yws87dosfV5ca8s7ZwvIiYbjiuMlOqPHX
	MHh688SdAD8LD+Bv/rHqHwOah64G3nw2oQxfKFFGaT1H5/AmKfS6sf9UmILY/Vjh4J9KLHDzDmV
	VJgeGj807hScX0zsQTSLWPnPWAQyfbZ81KM3e3U5pe4U96jtySFcDgn8nRz9Isbvr7Ec6olh8/q
	KBFZ9Xjn8WSM=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id 5b1f17b1804b1-4bdd4b0941bmr399316475e9.16.1798646572249;
        Wed, 30 Dec 2026 08:02:52 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm827783425e9.15.2026.12.30.08.02.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:02:50 -0800 (PST)
Message-ID: <40dc1f37-a04d-4a73-9405-31f80aec1c68@suse.com>
Date: Wed, 30 Dec 2026 17:02:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] module: load codetags before parsing parameters
To: desmitry@gmail.com
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kent Overstreet <kent.overstreet@linux.dev>, Hao Ge <hao.ge@linux.dev>,
 linux-mm@kvack.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 05E02C0022
X-Rspamd-Server: rspam03
X-Stat-Signature: yzhym4kru1y7c3emhwqbirs16rdbw375
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798646573-72888
X-HE-Meta: U2FsdGVkX19zF2OqdMFL/p8sNpuxFm1Q8UqGUEoNwadyD15w4fczLdAlErYkckRhGzudASHO9ThMh1T7GDAiNuipDKMsYch1X372LLR/AYhCLNsuE/dSJLbI17Nd/LaL1MrqVNEp6b/I0MHC48Xi1pC6SMDC/lxETkLF8bRRPwBfy6h1OfmUhtqXFTfyl6V/F/1d4WlzauWk0GqluvPkImATqh/Mmbmuz2tbGxyz6ahydNYY7cz2+cevc4WhlkHmXpjUKNzIWYhT8NoZLtqfvlBTqw0/rRARw5I1BS6cuuM6QpSwdga4TRhB8nSzFyUa5/882z4rOFlJQpOwmadkBU8ZAKBbfKjM2ZUau6uN1ydT08ZPBfIInDieRiXJTaEhjiC4LyF/dzAlwTDGEb65tBZLZKfdv9scgeYkFZBack5g2fGql/QRqJ/TAAvWgWU3WkVVuxUz7BvINptDIDolSIBq6iuuCSE0MpuyrBDLUc9Tzc756eRhhCv0Ba1k0eJ80YrjBh+rXelkucLcYwDY4Fm5G5UgJybmDvaGHrbehNjiU24b9YbNny1eoNdrs1WIzJejKj+ZYc2a8QhCnwXU4aEfzoVWhOIxr+yFXIHG310j8SiVOpofXUm+We9N0E2nOzqrWDRRVmlPAPQtJ+eOGQfYUzoKl3ydAXmObdu6paQoyrh89HKKgxUszqfTPy/j0uk1U7X32DjPFWGR24r+pfZFLxw43vGtWHu4P6PWnyzsU5CPD0Ww4Lx1zPibQapE7LOSGT42fOBrUFGbLESvewmq8k+pvCLrm1ldPpJDZFxWg5We0evsLyr+HIb9uYmU6srKUMK69IVvZdDBuW2qShAiiZRWZ6TdFSfQ3j3s23VvI40A36RMNGt3vNoBSdfFE7PW9RAC1cj/ZTSDw5/gIAXH9XsSTjYJbzsKq0ZVKEJlYelOsaptLwjSHgamlwrq85ndp1mkJJ037xE59pL
 BzaAlZfj
 ibMZx4iSfkIoHuTGiUci7hJnA6XTloXVEiFbA3NF9PmLz3K6UZNoJF2ZSbl5A2uQ6ikk1e992UZNeSx7Mipxo9FLJwZOfAuQD/iFSPAjf0BSXl26wjCnziJtMsT7dSgLFRyr4uNrRherQ8+9ImLmG+YzfcTGSgL+/KZFiIeeDbNfvHGUG8j4gTfym34q6RCjq0MYRU0mxqUafRCMy2P72B2IC8bna9FnVcpucFUi06N1YoDB+kE70rCl9ZTCY6EFrynJvw+ir3S6bNncwgRZtMR5tdUQLzC1g005ZZLK3KM+/oLtAK9amd1e+8IsrPe8KHAxiYq4v3rMjdbhwtRQV7G0PsEoSKSOAb3doKybo7hLkWLYUZTZhoPouKsotM1GW+d9TQ/h3ymEnEqJmkYxXB1IWjVWYdtTWJYTYrp7lIwI9/Czx34zsvsmNfrvCIO2OyUQRb8N7OZamG5WLMpUVCNmXV/++nHutS795YJ6BiKhwyt2hIqhZb4LOXbV/Hhei750n3ybnP68JpokUTwW41lybjAfKLGNgAzUIUdZLdgCDiEzNulcHq6pebGTLacpLH25Ljvc49c8HQ+KmNGyqXtZXdZhhmqqycVUPiXf0y/FCGFbF/NBIcEHOmSF9fnyBmJqvatAl8GQl9aGoFDsz0tYiXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/27/26 6:59 AM, Dmitry Bakhmatov via B4 Relay wrote:
> From: Dmitry Bakhmatov <desmitry@gmail.com>
> 
> The callback of a module parameter may allocate memory. With memory
> allocation profiling enabled, the allocation is accounted to a tag of the
> module, but load_module() calls parse_args() before codetag_load_module()
> allocates the per-CPU counters of the tags. The kernel then writes through
> a NULL per-CPU pointer:
> 
>   BUG: unable to handle page fault for address: ffff88809db24008
>   RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
>   Call Trace:
>    __kmalloc_noprof+0x17c/0x190
>    quirks_param_set+0xd7/0x340 [nvme]
>    parse_args+0x12c/0x260
>    load_module+0x168a/0x1890
> 
> This one is nvme.quirks= with nvme built as a module. When it happens in
> the initramfs, the machine doesn't find its root disk.
> 
> Load the codetags right before parse_args(). Unload them when one of the
> steps that follow fails; that wasn't needed as long as
> codetag_load_module() came last.
> 
> Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>

Looks ok to me from the module loader's perspective.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr

