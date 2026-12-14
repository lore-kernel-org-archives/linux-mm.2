Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C59F606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKTzhcpx
Received: by kanga.kvack.org (Postfix)
	id A84A36B05B3; Sun, 13 Dec 2026 22:43:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5C626B05B5; Sun, 13 Dec 2026 22:43:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94B106B05B6; Sun, 13 Dec 2026 22:43:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7107F6B05B3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:43:19 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 03BEC14022C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:43:18 +0000 (UTC)
X-FDA: 85541193318.23.431831C
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3515B40005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:43:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tKTzhcpx;
	spf=pass (imf27.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797219797;
	b=50/PMR69ieSzZMP+3/CGOjlXES2ZK9udIy1DHQRGvBl6hJpze2NN8K7MvPEcfYO3ZihvQD
	I8XQkJYuB88qox6M+IcDx1MsApZDhQMsDOxoF3WHEwmpJk7UwSbbFEN9pRQRLZmjprRN25
	j5l54Yk1qzjWIQoamP44R/opuPwOzcE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797219797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
	b=L8dCBlQqEm4Jyvl/MjfK0URoFE+Y+LNyoSOPAN78meGwt+31FU5kyOXD89r0t1H5AFX/3X
	qeM2AEgN9phKPgpFY7AwbbnCs2YA6rU6qPePtVIQaGoO4PAyxay/w88jLMZKTmlmKKPtzw
	nu1pw+FMKUsdIJJAJOxd/um1o+OIrK4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tKTzhcpx;
	spf=pass (imf27.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f402a5e13bso20096995ad.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219796; x=1797824596; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
        b=tKTzhcpx8mG7C6GHizp4RQp0ckoJc7dk0k7NC0pbUeK94TlYSjN9OhIxo3Eg1+Nqx/
         o7AfFrQ9tyvECfZDqAemja/E0CMcCWIZ7jKZ+uSz7fLhehbBzY+hPwTUsQcEFfTml+h4
         jHBS0R3o8KDLzzCZLdnaPkX3njGXMgk/C0l2f4n+KSBeFUVmw6pq9f7O+xIITZPqouAU
         q8mYBJVQWmeVxcpllYD1bcE6neJDjG+1sMY00SR8SlS21ptzFvhvqL+2G/Cb9/IGcTDf
         4jm02GUBXOowYDIEGgcrbdMNokmzHu+9xXWEBfb4mItQECJB2R1L3QNDHj4dQfaL2yqf
         wxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219796; x=1797824596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
        b=SBw6lQBxf4NatFuDFLfSos7jjapGTNlllG/OFC4C/LM0Ysuu7JnEZn/YVGR2+S5gGF
         9IGwk57/oGDELVF6vJ0P14acb5YzIhNf8CoB2MPHtfEfuRDGfPggQps/ZsI4v8dHbPaT
         RjhjeVbc6kyYZG7L+64hDrCIWJfI/jtDwDgRwUcwHyAWCRBORAKZZtjnRAtTrh5g/Qpe
         q2ULPsslcLjf/n44iIxyecQmG1IA1L5jcSLt8VMhhEtwgqVdMJWA5pTzNsFKuHyWYXhk
         d6F61oBwh7VAV8gB3XKEwcqJ/5LNf/3LJeWVsTsWvJVOzlMA+S3XJEhQA2w0+GVjrTZH
         Ihug==
X-Forwarded-Encrypted: i=1; AL+hErGhKMfPaVKFi5gNtWG/tRlSe386jdk0YJbfqPavW5oiPJeX0OfcdoB1SQ/BX8K17Jo5YKfFAek6lQ==@kvack.org
X-Gm-Message-State: AB4q+uFNiiQrkOdQpfxxZBuzYe8w8P/jYObLG9U7bUAjfB/amUjGWozR
	4uaKGnozQYYySWQxaDAOkVm+pSK+wfU1WA0RuQ7RKcu9pLvS0c/dlhEz
X-Gm-Gg: AZFdTZd4oEMPS91etIcTo7Ky1wvIQ8enLsQVQgSBmmSW0BBtdkHepYD+WQ8JLaUJt0y
	M9FUVe55+rQg+PDTQv88F002lgNvY19JZfsVlqPV+l+3CNUW5bH68EplVGMxVcDrXlhnAbMjTW2
	8s/JkzDaobvzv6WvwNO6aN+54wellxRR5i73Brpym26VMvgtR4Cw1CjIsotLrh8XELXyzIx2w5h
	ffiHDB2LthlgkNOctGz0tHMylhNbWfvOBdIfbkKhcr10g8g50i4UT1+vIPbG1uy0OWT5pqIps8M
	vvVkUHODK0Z6X452cdFbfYZsFt32JZBgLaBnMvENPFB+YJTIE5/ARREwqtL80MJUByKyiEmKeYM
	v17hXDXOeTprUuSity2lCZl7nq6Uv6V5c/Pn4mnzGPi4B339vDIDT0Hnih5n6ahRHG9msUPklnd
	moUaMHIYDs5ceRbU4/BL7TDrvGeYr9mhAxJkVdgQ1c5FV4Gy9zQBrfmo5PUVYQGcsRbqGa5dsuf
	lLdoBm6OZkgcP5JwP4uJlQuzsI0C155fYLEWr4RbljDmj1FhVSYyFB7N2OjQvfdm2PwCJfYq7Gr
	L3IpPgVsduir+4PU57Zlns8A93yFdLSw2EyP++BNtIo2FJJLOIsOgCKivIiA7g4a6Q==
X-Received: by 2002:a17:903:18a:b0:2ed:118e:7fa3 with SMTP id d9443c01a7336-2f4a92d7b88mr40666755ad.39.1797219795928;
        Sun, 13 Dec 2026 19:43:15 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm28333615ad.16.2026.12.13.19.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:43:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:43:09 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Linux Memory Management List <linux-mm@kvack.org>
Subject: Re: mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from
 constant value (80000000000000 becomes 0)
Message-ID: <1dfdbf43-2081-4b55-baba-644c39c89e7d@gmail.com>
References: <20261213110650.vnxiuV7u-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213110650.vnxiuV7u-lkp@intel.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3515B40005
X-Stat-Signature: n4emergmawx811u5dwewx939eqdwa91y
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797219797-745910
X-HE-Meta: U2FsdGVkX19WRFEQXBeTmY7BvbDlgDJS8+xm/JeARU2a5pB9SgQXnOj9mEwCimi5Fao+1YnaMA33As11A8lRtJvJrgkX5sGEs36P/CFY5wvReblpMLHl6xH1O6TdzGira3lG56T5fVqQJB99M8kWzqaXbvujR0ah4X/7v6DalUIZnnaDCWMzxRPk0dzSYTUPzjeygWHEWs2Dt4nEbSLhOvgX4S5xv/pPvFR3IRjqGjbjEMtX1sifNS6A4A38+p7k4jKZVqPxWjNaQH9GGmTaLhE8qGZ0fsDGlw0557da4FxVlM07rmX7AzmiQ54LiVeiAm0Hf6NKtB44jw59sTK6bJ5XVXer9JZtdSA8g3pjnuLyc9xJao6VAlio5zMsRUt1kozQ9ktadDcEbPR/p5/dbxiZdYDrU1yPmH/yyO0rAOBMKvFFE6XsFa5QxP9D7LvzcOmLxLFsO9a9Vvdp+Y58OuVjcxqM7+pr4XIS+ftXyVyRuAdlP325fRdVFVA9GUJAsWvm26gCQzdWBPXHDJWWwz2+D34OKH0FAK03COOLcd3GuJ9FGv8W/nhKVCfKgj3iNiDhreShRs3xI7ke+jU1xWci+Ovv3eQQh72dOTYh5Amh47A+f1uDGDrgGb2OEJxHA26Su8x1VEqBVnjiblYoFWHL4tB9nm8uTX06eoKM7e4hJToJRhssa8Mm+LbS5suIOqU2zR/tDiN1DoN104/dF9LRCgCGSuo8fUx93/wWbkAlTgS1sfPaeyFYIsflRYnxxk9f7+V3rQpW3sPBvKI2GxnQw4q2wE+ylDJtBIQ7MVt7yVtvU2fp4o2FA/feGPcl6Hri44YSYp7qlJUv1ZF1OwDGCv+gFQlO4xoyKDSAkBVgzn9KOXvDvqB9NOkDmgWOv6SvSKF31UbJW18IqrSOLZl41tQwVN7O9HLcz7E5NpMx6FSLKIiaSO3FfpUgbWHUyfJjPclO4xFcShwC2+6
 f/Em2mbM
 VRM3YkV6J2CuLvrVGxPWEcCostOXOEZYXpcUBktjVQfZoFZ+GjUvEJLEQg4Gn4Tt2JId2EfNLB88aKJjNlmiWKJPike07JM6vvvcFFYLftJuMDQS5GeRv3lfdCbyqBPqkWXwU9EZ0hzyoyGXYfffvrLnkdCIotE09Y0OG8Lezkp4Duw81fykmJ1bt7FH8BNkbPlIaavh+DOqGDEuPuwd50YCZqXNw7ARKztJnbAbozLBZ80yij+BocRyO1u5VMTCDRWM8eWXa6dQ92+ZPUg1ASrzV8/Qm54rQPfdBCrkTJL+nY1L0CBac3tjXB59cKkJCSGmrl5lc6NSXQM4lGV3lKBzKmVZSYX6eh+YZHLi7XzuH/r9wStz4x6UbCUV9SrWBK7SWNXd2ESDXlPENXARuMGy9Ei4da7mf43fVLo7cELjjrvswupuBKT2/HsJLWzc+p5yDsutA3Jv0wy1nsiKAhQM9m3FelCTP8LQnGqTDcR+d6PzbgJw3LOuCu0QyD/rQsbk0hPF582kITc4t30QJ3kU7O9BQBADEfdCUUYPfQBms9vhcJSg4th13tQqmZSA0GpdGklMG28ssE4llde+yC1KS05Yg2q6CqGAWJseTblDLqESuBLnvBeYslWm84mwv8GNrWiG9xQ2LW/Mb6pHJ/5YfBAGbhKy5GMuysi0zagRXblMDo79DOsChcTB4D1qMloVhtjs7x7koHr9tUqeXgwtzrjCgIZ1LjOaI+si/BXJwXTxVLR+hRvpt/2d2SFYzUNoQVS18wZcJD1o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:07:57AM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
> commit: 9ee6e52616a3231a34236220fb901675fda40291 mm: move drivers/char/mem.c to mm/char-mem.c
> date:   9 weeks ago
> config: arm-randconfig-r2304-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 9ee6e52616a3 ("mm: move drivers/char/mem.c to mm/char-mem.c")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
>    mm/khugepaged.c:1738:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
>
> vim +735 mm/khugepaged.c
>
> [...]
>
> :::::: The code at line 735 was first introduced by commit
> :::::: 05620419776ab07f1d057bdca5be846f263df1fd mm: khugepaged: skip lazy-free folios

I can stably reproduce this issue locally.

It was introduced by commit f2950706871c ("ARM: 8108/1: mm: Introduce
{pte,pmd}_isset and {pte,pmd}_isclear"); LKP points to 9ee6e52616a3 only
because that commit modified mm/Makefile and triggered a full sparse
scan of mm/, while 05620419776a just is the commit that first introduced
pte_dirty() in mm/khugepaged.c.

I have submitted a fix patch to fix it, as follows:

https://lore.kernel.org/linux-mm/20261214033359.1231222-1-vernon2gm@gmail.com/

--
Cheers,
Vernon

