Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3942606A322
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihtVAnTx
Received: by kanga.kvack.org (Postfix)
	id C914A6B05B2; Mon, 14 Dec 2026 13:18:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1A116B05B3; Mon, 14 Dec 2026 13:18:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD2856B05B4; Mon, 14 Dec 2026 13:18:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 699E06B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:18:30 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D4CE5A04B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:18:29 +0000 (UTC)
X-FDA: 85543398738.15.174315E
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf31.hostedemail.com (Postfix) with ESMTP id BBF4C20006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:18:27 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ihtVAnTx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf31.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797272307;
	b=KMxfBjMyGV0vxQ/y0VXDn2dwfPlXHOKLKKyYj2IeIC+59THbZnG7AkYgK2EuIZv1mOKKCw
	bLTiGi9Ne4p9qoP7V0pkpHdPLsrd7FqJxLG5Qqgl2xQBanv/09xzKNa8SxedjRZL2XM7G+
	1/ZrfW454Okt0zw6PUBoIuG3kEylXdQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272307;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
	b=fWbpi9s3pJtNzi4iIYR2sXB6pNFb7DCsI9KuTg7d/fZs+s/vk8krUdvTxdGpmcoEE6ubUF
	9pVDAGRAWMUjVHHikQjE2BMBYaozRpDoa6lxv7UwK4iqihUFKlaiWIrWDpd7wQPUFGS3Zs
	7uXWqDAPXfkAcUACCXYWSx+JxKB+KJE=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ihtVAnTx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf31.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55c7445cf85so10501cf.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272307; cv=none;
        d=google.com; s=arc-20260327;
        b=GeCyFrNKYfHkv+qjdE+MxpV5XDHYTdedneU+N3sDLlqpxcaDtvJX3HBrbYDKK/5cvt
         IhQijBkurJsXyYEuX5FhcAtq2FKfgrv4yWp8Z1YbHtjgK4Sav9z3CuAOaqw0/Oki0KXB
         TesTaxJPnhA0p5Bt52oLOI48WjAfVHPI1oWA22PCKqAqzKMUiJ7Eo4MxBmdPn/fCPGD9
         clfaTMYcd4XZ9V0dOb00HXrspb3ijuI2gKUd2XAagv30FIl0hE4qdwvWPYA+1N26r/y2
         KjHOGBNUzJEJ5jQxA4g0cccj4fYZUSjWc/C+auOkXnRVCSwD6QEc/ppqRspXDLdLEwNj
         A/Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        fh=Mu32A2PjCyORSNLWGfSfirOzrbvQdL2NJcstTf6rXU8=;
        b=g0jiLD0+nCyfzm9zVYQamrb5SSunY6Ql/7teacgPkcN4PoZwFECLP6h6W4e63jb1mG
         rZPuoeKY4MJm/4iqrbe2VRqz8BW09/MC+sfQ0KAHB3rNan1+ZCOomu86rVcogJ/5EpDJ
         JCxKmLlEParrquDEsxZHNYEcVkLCvbAkwr4Gqx8Zb3jJPO0BAXGZVWjOU/qhKyoI1J4h
         Dp+jDdWkfScIn0u9FlPjNmVlcnqnx+HIaHVU/OMc1+L1O319FG1UO2yqdJG6CfDKMNOp
         u+eZR1xQNEikVjSmmTb9BKHHFm49A6AP1FGK2TZ+HWIXohjoKJi3UJvkHVeH10thGyf+
         GeaQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272307; x=1797877107; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=ihtVAnTxmUNUYORQIXbnqn82AxHBlxkNlfSvYql/mIfHZzzgL7fN+k/FUEc5Rwyj29
         gL1TPkkY8iDxhPS877BHa5fdx+wn4NF4BsTA342AR0uuZsicRiAJZZ0UGE3inmshUb8n
         WpUQfhuvoBzEuoR6N+WNgOVje+S4wn9f8RD668b9rI15liRQzopDEPxpVADlABbiAxYR
         1Gr/ynDBRvzzeYCkCiMKTMyg/v2DRLsDYGlbopGODwwx9m0ssDNVZwARcmk+vrXBxmSE
         nPdmtCQ23DQuXQdF1cDEImAVstuB5DFz9BYQRQ6vVYhuJ9UvgxnrTwkivDbSBf0nNyR0
         gkqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272307; x=1797877107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=TKkOcbatEKsgR0HeyellncgxD+KtjsxsBSqU3LuxV4vzQc2xxHMxuF/kMZio57qAU5
         C3E/0BoW7vHNDsL8kOSbxr3CxyurDPBgSr5p8nbEleOqhrze3dpCflKM21Wqp/5+rgH9
         96BS1udwv67wXdfxLAdEwdMiFkIn8wA+Toj+dhfN88wu0QYhEOjdGctmFc1/p1vq3nyB
         nA3yGQT1SF6yZzxvUIMxmMQh7RnhoFkkl24pxwc3jzGPkfaF3ewxjAg6kXiNEYjZRKx7
         47grbHOlMZEd0VItkwaQ86yxiahq+t6BI6zS7mpBQ6MJITnWolvAGDf5MT0TMYzSV6GD
         1pOQ==
X-Forwarded-Encrypted: i=1; AL+hErGGjJSSS2pq6AeZwHlDqJqLe0kQmVgVjGSZddT+MdJU+fdO8jQKg2A+VPj9N4Zhpf8O84Md+NYYGw==@kvack.org
X-Gm-Message-State: APuU4Z9PCWl/rJY8jKsPTrCTcFeqyGrUl0aFMFiCeFmUJgUUd+YX9pJO
	s4cgp7UaZ74SSAqBZcoMt5E0RamL+n+G6DE4Q0PKR55SuD2RqMPk+aDhwonplyIVMg+N7V/eXlo
	cAH+VVA8KHPF6mEGF4RV7jSnCKIPz0/EiBE6JDLFY
X-Gm-Gg: AZFdTZdrRNkZoIXpwxispcpXkxPW6QmclwkhlxAJaDpJ/sK3YupEz+dvOxZGIsXxu/m
	6gRjDU/F2Yt2HXq+sznRymh22yB6D7yiXA5ciSqgaLTaiTb7yp/sVUZbAxok4PF2/f71y0R9etM
	EPdAWAXRUCC56NuCaXzXFhXM5zj5qjrCCWXSgu1jPjIeoQ/50xwcdlwCCONjoAxR771JKHcpOD5
	xrZC+9lHaKJKxPV0o92ArO6kyWi816cwi/JqJ1kAQUKNsjgLuHsn/s8ixYsFiXcjRnM799/pZ7k
	f4nhhUST9V26jyAM4sKZno7ks4jQCHKYH9LLuaokbq4t56FPEHGKxgRCveQRYmCBQa098WDCGvJ
	YuuPdvmcNSRc1tNgVm3zFz/ANM8SQdkkt8vNOa6lHJVvfhk1jp+umL0bKU6mDjg19/5BhV+4mw1
	RHg0bGk5cDrDF5KnedOrPWL3Snbo0TH4ImRJ8HgmkgwfbWpcE=
X-Received: by 2002:a05:622a:2516:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5602f37f410mr121191cf.5.1797272306312; Mon, 14 Dec 2026
 10:18:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com> <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
In-Reply-To: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:18:15 -0800
X-Gm-Features: Aa3M54qU0SJax-iiARVMTNrJ95TjJzyWW9RUB9VjDdMaG4o3iqsgPsjUC90ay74
Message-ID: <CANruzcRKnGVyHQ+A_hKrvOSstpTALKveT0Z+-_R7=pLREQAyTA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, djbw@kernel.org, vishal.l.verma@intel.com, 
	dave.jiang@intel.com, alison.schofield@intel.com, 
	pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: BBF4C20006
X-Rspamd-Server: rspam03
X-Stat-Signature: ehf6j31zcahyjkrga18y5dfeyzwoyjzr
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797272307-640820
X-HE-Meta: U2FsdGVkX1/PrWZJl2m0xf4mlObSTRMSVSClIylEOLxkU+UG5FKeSBG8ZEZdd3u/uUjMuJqJiGyDtC97jJ3bFwsR9AU9CcBbm7JtCU5KrPYykZUmV9Bg6XWnyab7fqkdQkMWRXl9SKoNdtvRAl15q+w2UN78yLU3mc3Jen7Zj3J3afEhxRqcPpifX/hmMXS6KjJcmZD57GfRul4SrhSMOEq1SrpDmCBlt0X7GDn2bOwT4G0WYEgY2tBCNrCQH7DuDVjmujkSW3QdtQRCkRR7L9RIl8+v61zx90LIGillMNIDy8K1ePXUQr8JNjHDN1jsQFd7A5X09ko86345d2+hZ1Hum6XgZ7u1SABgw51pd0RvOIXoq4O1Cf/QEviqmzMtaULPpiUWBsumeen7IpUvLZRW40C6h3Jsv+zLflYQ9HzqbbtGfJzd2B3D58dRdv8GVFSji1Mx/RbIrVN9fOUGSWLIHkKyFnJrjPJ2xyVXIna5ZNxdXWEWhiA+qAufC6oIVoUdHUWq8gxCd7vgG6hc/P/SD4EfDghqMqgf3FNAw1gdH0Sj7x/yjShhCWg3y9SvYvdleO7iNUmk/HG3lo0lp/EM15F0Fy1jgRPKTtPDGp+Edci3fcB0lCRG4VsiRdLHtKs9vLeOcFx3xuMD/jpWwGcw7M++SMEo459nCmGfvrNCnQKiRAB7umWzXekVlM73Cv+mPn4fQsL6eRFIDQ1JbIS5rIJxvFKZGm5xUIkQ/AJPGplTWQMbBDvdC8Xak6nCwkKvo2PAUqiiDAcciuouyPavYWyfqpH8AqgYAEDbDDA1AbOLsdRI/ut062AJCQMW/fZZaU1vEZNj8xGWxI+0wHIbXhs10N3dD1LaNJLrh22e/S781E91bxkBjaLIGPxcUtv5zyUMDOSDNFmo3Z0b8YCvS+csSOy1jCUiQkoBU/V/va1inislltzl1fMe6XWzyJCfhJ3ReGCD21f3Z23
 VeQBmqHg
 MLeHhHJTHtTVWqzNmiHFxH9Xc9/kGFRwlKzPVBCO/dwtRfSLufHgieo0jDInZ2HG8pXVhf/A7b1LUzRFO2eAHx++9ddMnRKKY0rm0B//ZUA5YC/zx9DOgr8bTgcXWmQUnD85KCMe8tDMIe1LgR0aPR32+kgQoyGQXLJNTK3RHULJeiDC8KacWvFv8HZiuXHUP0VFLSIQyML9VYHDcRBoUrskBavMM5orvNJDTtUy0ktZdQ1fTqE9PIpGyejmK3FPMnRodvk21ZLV1FDyljH2SOvjRq/9fu+Lh/M4rVZv4zRfh2NQFmWHAyT8WGr/zuOyVMOEM/nLWub00qHBhaPA6r1T7S81UGUUB5EVTWyUo1k58vLQ8CYSK//b2CTRlWn99Zudn1sFLTpBB8Byk1ZgWedSuGXtN2b2ewR4pCog6403M2/+uVWOkF7xuDT1ChCBmAoaIBodv809hAa2Gom5V5/Vp2w5Yd2ePoE1j8UDP7ZP2tpCkarIXZLWB5Y5Vl7Dak3mC9gv9Tv6pxftaXOQ2het4APDYWGevpmNnryyCzYA0rcx92imaSTOOr6PAkMaXROfCymYPksjhT9uGL+kPuY9DlA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:38=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> > I was trying to keep the errno unchanged for existing character
> > devices, but being consistent with block devices makes more sense.
>
> I'd keep what you had. I'd rather not change the error for all other
> character devices. EOPNOTSUPP might cause userspace to "emulate it" and
> that makes no sense for e.g., a tty.

Gotcha! I just posted v1 yesterday; it diverges from your comment
here, so I will fix that in v2.

https://lore.kernel.org/linux-mm/20261214030448.2826328-6-souravpanda@googl=
e.com/

