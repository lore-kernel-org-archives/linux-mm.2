Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7061C606A683
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 04:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HXXZwyi1
Received: by kanga.kvack.org (Postfix)
	id 62BA56B05B2; Thu, 31 Dec 2026 23:31:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 603C06B05B3; Thu, 31 Dec 2026 23:31:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F2C86B05B4; Thu, 31 Dec 2026 23:31:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 278586B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 23:31:49 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 876E9A03D1
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 04:31:48 +0000 (UTC)
X-FDA: 85606633896.22.427D5DF
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0A80A80002
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 04:31:45 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HXXZwyi1;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf02.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798777906;
	b=4xPC6EF8r4kvK4Ell3hiv8BV+f29TZqEOttPrWA4zhfRvoWXRDgI+uP1pg64BWzMGEQtcy
	O6LM4SIYUhSw7rKTxysbvrCnsFEPrVOuHl5Ttux51Pt56FjxOW31Q0Y95IzG+jsPEn1+7k
	Cz/MniYL76miIzyB87i+OOwvcNqWXO4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798777906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=0dRm0J8+ED7MVHpTVNzLOrVj1wI+Bm0dafbK/XWU2uJbEz1/l3IUctOhhMNg/epf7OmzDa
	RqfNlrdXFVuTSIP0pw6f/Se1axE3NYONvz4cv6/MPFm1maL7ax9Hga5p/PJJ79QgTO9sst
	vnFve/Cm1g0oqJgXH0OkUyrc6/uJ7MA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HXXZwyi1;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf02.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798777905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=HXXZwyi14D4i4CsyV52ootqkiX4U64Akpfzm87H38AIzt9Ep08tpzVEAS13HVN/q7f0xRM
	pExibNzFTk9mXK5qgkqW3svkxuXIgWfKWrLKsZ41Z7Oyo1iScnbpSyLCG/h/tVLPy5q+Eb
	xKoFPeo9I+M7MRaMOLrUsae8Uxr2+KA=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-355-7A3kGBunPlC11QuRUHXQcA-1; Fri, 1 Jan 2027 04:31:43 +0000
X-MC-Unique: 7A3kGBunPlC11QuRUHXQcA-1
X-Mimecast-MFC-AGG-ID: 7A3kGBunPlC11QuRUHXQcA_1798777902
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so7287294a91.2
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 20:31:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777902; x=1799382702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
        b=NNSgsYKT2SyaPk1hztKBumhc65qiwBfMzRCQzSGuz5ojPthclcgsybbUalmLFrPTIj
         lwV6LtEMeERpMZqXQbcvAZoaVg7ZTaHL+IHSlYfFffqs9cuObsuIySUUDxDiV6WZaGSf
         256i600XDBeJPODxWE//RZRYHpl50w7OIDl1jsFT4nQZAOhSpi8j7DYFBGpnYHlfYjKP
         uiBXXYr+sbGKVtxQ4Cm17/IPwjnBoXPD+gffK/9v91AZ4R/1rfFZzbfHoZ60UzJU8fc6
         /npbbGT3fqsG5ZScjxMJgltHYadwfgWMAlzNJ6s3UVqWoO6J9CwZ+H8PO44HWyvp5Ydy
         8EHw==
X-Forwarded-Encrypted: i=1; AL+hErHECrwFYpIR9LKRM7g14h4FuUdaxmvmr82SEz6vBUVYNtPVo6jsWz2c7+4QJTeWGeIDMxUCMjUDMw==@kvack.org
X-Gm-Message-State: AB4q+uGC//El5dw8jMKPYiVgLkijDn1WTKaRlFolsWm0pV1FeppI6c5w
	Hqa57hjUuHoIhweehtBRg8ho5pgnL47JQlWSDNjk+/tBrUEuD850qv59OQDeKvxn3gL//0az6ZZ
	k5sqWATtMlj/vu5p9qH58SH3UAMzy49Wkd79pQLS7lhabWd5PTlfI
X-Gm-Gg: AZFdTZcvWJ8344Xh8ZOuMJ75ATsmdha6wat5vRuI1rizW6aFCr3dy+qJW5BV+a8OJfx
	j1HrWucbIMRXIkuvSCGsLN0aHMqfcPYrSa433BK+kkg6UF9lR8rfmfYGhy/Uj+/BMlnLPRGX5xc
	rf7TM1cfVSiQfphy+TKBaKpNEZOlQ6tJ3V1KNuLa+gcpoOGHIjfa7vB61zFJBB6jCuJVx/bGmHt
	/w3TLBp2Yb6QajBbH8rgBidT+W6UBTWuNmzmDWhsiPS+VnU55znXGS6iJmXttnYx5G5Me4TtW4Z
	w7LWq8dUviPT4KhcU89fg7Rmri9DOc9kk7AAffjop6qcM5IXaJfBUX89FTieZ3ytuefw+NGO4OE
	lhz7sZ1ZnsikodHwTmN7xXACk+TrJR3lVFTqbiu2u9e5JxiFvNTEVRSojwqoSbJW0scD/xI8DFH
	SNfTuN1wRXhtS5HYUNY/xgAJ+wuwWVkZ8iIoeVQ8t3A1C1TH0zRpJ76w==
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949402a91.5.1798777902339;
        Thu, 31 Dec 2026 20:31:42 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949380a91.5.1798777901815;
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm2931960a91.11.2026.12.31.20.31.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Message-ID: <d22cd967-3b61-48a2-a406-fe9a3a7e365f@redhat.com>
Date: Fri, 1 Jan 2027 10:01:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PbO1vAy3dPK6ssS7Hb_5riky2XL3Os_QXsATHfPfBLI_1798777902
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: y8qe61h1tq7ntkg9p46a6oerektod1wf
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 0A80A80002
X-HE-Tag: 1798777905-502167
X-HE-Meta: U2FsdGVkX1/BdnHbHWjkhpgyhzKmUGVHGPi7QBOValvKQehWARSHzCR9op/RIrJ6G1S65JQn2lQpFEQQSI2zpGk0LMccLBR7JnMzcqPefZQ2FP+TTQpPf/nwXc9S+fQU7RmKZJ2aasMZAjjlbT9kVJnym0vJZ4ONYJDrksDSUe3ydabVhf4exTC9dkLnYNm/HouldmbbDmearMk8I+0Bnq6FBIPCC08D9JN+4sk8c1dil1cfdHUsRbyecnw7Cx6Qe5AdDYBbTwkwAmrHQBuk1wlCafMkiy3IyQC46tWGu4ADwxQDfMnkeqep456kqifGCvpP3oPP0rjSlJFOxWKchvS4jjslKPsfUx8aBWE3CvAxaIoqOD7yKRyu+B954YPx0QM0B1NWoilOrFEpZ59oLzrayHkRYbOikolTg0h5h8N2Zg9Tg3ThSzwgxLYEbB9sGfERDym7qgj8He/1139OaFrJgvqIZA/1mR2a3TqQ/8iqKGnzu4YPXNHgdEgXMluPDl01rmL58n9FyEqErXyTzfyEtICZaSRZBPBiLAPvG8SKzGKLWGu4jijRNwvikiZhcpVyFfZEcBmNiQTuV3roCl6pbgROjbkMfu+uGrngppndEY7m9uedcCGFazUNJKtoj4u7kqVcV64+QDa14ROwT93ik/4otkbUoFlhAaSTvK4xf5h/Xz1Ks9zllsxZHXj2GYDcYfH8TR8+GBOHiQGQXu0Cvq0a/pgmiGXNHp1vEcjvaRDQaEujvZC1yNqfZJB1O8jU+7lM4s/FYEon6uGmcLYixdIpj0jdVk8KwCvVMp6d4X38kWfWtf2dYgxvEJNCrS316HGzm9iemGMVdxO8uvFCCSa3ivIx2uEMHNA8gNDHsRYbPQPPZw1gWg93hHi6AwWjoLxUmixcIFL9xph3/NUh9mhQtIER31PGPd+WEXLi3QcInGNJIP+39LYsGoSI5RCmBAaMwjat3+5I7CD
 5TzzTVKJ
 C4Kva/iDshtj8T7INXb+6OjslWln5iVSActEzMI1+ulZZ/mIRQImtKH0uFSnvGoitKbHLi1G5Q5VIlOCkUd1B3YIWHmBwZXhdvB7nNJVmUVKtNumbfVOUbkX/+uXO6KInwi9NowG7Bknf3m8uqKAHeY79kDnexyKW4n6mZ7nmsLOAaoXkjYexAekRKQYt5kNrPWv0GkCVmlfBNT5bl29b0dK4g4RlQ+iqO6MNvSenxCXs3tIpx6K9zuckoU9DHdGOq3aumRwT0wWl6Tmp53kOsRWgvYuwCaRiC6Yu8UwsxGNp+qzCfU0bwsV8+ffoTUHQveif5VU6FpGIwhnzC+TYaSNr67/eqCO2NlfyFNRDS3RHhKSQJ3TIWnp4BQb8lnZjdC8NiFGWSsLt3IKcIh+ArJaCf9ugCDl0LVxBI626Lflp6q6aCgvEAQJtaXbWkClSfXNXwXKkA+Y/8l6DGnSrDxuu2ehBYUjhsgM5P3gauE7bHbyf3Pih3Mf5C0cl06BnAvh+qJKrL/YKFaFyu3EqDUyXQ7BgOvTJ2iMYh1DhJh6IeyVvF2Qx5qtZCihcEjBAHT6pDJZi93Wc2v1Y6U4sJXIT+2fFov2yxEPaJ/2eE2reiOlg/LlNbZCxvORHqt9I380CSJGbwmvrHIDNPbL9yF0wnCVpl4EXavosSU3jArmJCCquDAetLdf3lzDa7Gr/mszCv6Lj3YMU2Kvu3Io8UnPuipxlKneMdtLxZBTJuIjrmi0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..0c7dd2e9dbb9 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
>  		if (!val || len != sizeof(phys_addr_t))
>  			continue;
>  
> -		if ((phys_addr_t)*val == target_phys) {
> +		if ((phys_addr_t)get_unaligned(val) == target_phys) {
This fix for the reader makes sense to me for old FDTs already in
memory, and AFAICT it's the only thing that can help there.

What I wasn't sure about - unless I'm misreading kho_add_subtree() -
is that the writer still creates that same 20-byte stride. So a new
kernel writing this layout to an old kernel that doesn't have the
reader fix would still hit the misaligned load on the old side, IIUC.

I know a producer-only fix can't help already-persisted state, but
FWIW keeping your consumer fix and also making the writer emit a
small dummy property in between (or otherwise ensure 8-byte alignment
for the second value) would give us coverage for new->old as well;
otherwise please note the limitation for updates.

If there's history for why we keep the layout as-is, please let me
know and I'm happy to drop this.

Thanks for the series.
>  			fdt_del_node(root_fdt, off);
>  			kho_debugfs_blob_remove(&kho_out.dbg, blob);
>  			break;
> @@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	if (!val || len != sizeof(*val))
>  		return -EINVAL;
>  
> -	*phys = (phys_addr_t)*val;
> +	*phys = (phys_addr_t)get_unaligned(val);
>  
>  	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
>  	if (!val || len != sizeof(*val)) {
> @@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	}
>  
>  	if (size)
> -		*size = (size_t)*val;
> +		*size = (size_t)get_unaligned(val);
>  
>  	return 0;
>  }

-- 
Regards,
Mukesh Pilaniya


