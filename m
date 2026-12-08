Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AE76606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pji1+Uhu
Received: by kanga.kvack.org (Postfix)
	id A31706B05B5; Tue,  8 Dec 2026 07:34:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0B4D6B05B7; Tue,  8 Dec 2026 07:34:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91EA16B05B8; Tue,  8 Dec 2026 07:34:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2100C6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:34:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B44EF140AFD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:34:18 +0000 (UTC)
X-FDA: 85520758596.17.0233D63
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf28.hostedemail.com (Postfix) with ESMTP id D4F27C0010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:34:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pji1+Uhu;
	spf=pass (imf28.hostedemail.com: domain of urezki@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796733257;
	b=Qk8ONGx9FHHeu1AbdiuSxKYvzAaQHqzy1xVxtXq3upxVp6A99cixvzCxc59CrR63jruDM0
	5mi0ByUfkjWxKGISqAgl3aRc6ztfLITUiuygJj6ETsveIwiM7JwN5TPTZHNnW5IAQfh/n4
	UX/z9xW4ua3clGSotYCLZhC5H4/opwQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796733257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Ox34pvO98cNzDwj36UPMUMMgOzVtzC7tHafMDOKFR4=;
	b=4YSEO9PUADgDAdQyHs69EEkXai0i6w9utxIXElKahUMldq+Bgq3lXziFkHLtCWI1Qx5WI+
	aW5Nj9VryP4OvYJt6ELjYHiMZ+S/jUCJ8Bz4Sm25mZUnMucU+1dJDjE/kIVtEOClqOoDMK
	UlWumnQb7sMg0JmL47ZC/VG/AxhPHLs=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pji1+Uhu;
	spf=pass (imf28.hostedemail.com: domain of urezki@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso665428e87.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 04:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733255; x=1797338055; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Ox34pvO98cNzDwj36UPMUMMgOzVtzC7tHafMDOKFR4=;
        b=pji1+Uhuuet/4gGA+ltefVJQdM4ZOxstihIzX9ml467jCcFLOUMUsoKhYWpLePA2US
         ELIl/VmVq69jqk/70DEIKrLqPYMLum/eWXoHIGgf0mVFAeHaaseZnvroWdxKFolPmQMk
         0jr35RU252KGbnhcl8h8+oIeXXIgDgHmJTuiRQBLvNtX8YAo3+P1iBZqqusp0nNrS47D
         N6lJEYuXhZUfQh8M3Ao9TwYCiKJaZtd7ZrCNiIu8a45QP+txMKy4O35tSub3erG1ltz6
         d94a3TPI168t/OEUML01k4MnYPcOm6n6d9aZGt6bdXUz8JBd5TMS/oRRDvsrOsoxseC/
         OIbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733255; x=1797338055;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Ox34pvO98cNzDwj36UPMUMMgOzVtzC7tHafMDOKFR4=;
        b=QMuh225o41Ukq5ldm3hfkvS+KHCEuD0n/MrVFZBJAsbhTxT5jA4lsGIV8dv5lHINI5
         UoTaDAxfgQe4miMIJXIn3O12nF7PswuvaVOYgaCqgS/TaFptf9QT4gPK/HSQ3i1n7+Ey
         9tBGpuANvoevbD3iunjXPZ7Ygf4X+XUvfWpiqHhKtMkYEkSvWDrqs7VGs0yhrc/QtPss
         JUhDas2AErFdLgocVHACQyhRWDDEhh86W3iVVXPpQ1pzGLooJxnpLAlD99KuMIaw+Dco
         GZ8EhXRrvZno6r95Z5XnASvoX5UQMarrrDkUVXcnUvaZkiS9J34yySDgEZYvuddgtaSE
         eccg==
X-Forwarded-Encrypted: i=1; AL+hErHK5os63/4yNTnnMRPKiLwh4hlWrCKS82nTL001Wob4X/+kMeHEKqd4XfQvJd20YTtqquQT60pstw==@kvack.org
X-Gm-Message-State: AB4q+uG0z19cFBgJWJGP9j31iem5ehlWZap5n6Ify0welT9pbYeOGO6U
	z/0flH1497YOXW2qqnkpN0cAZwZH4ok4NoRWHItvdtKDwOdhkXs5ImaZ
X-Gm-Gg: AZFdTZdE0Fj6HvwvljzT3JfMHOgVNXAgPCoJWbRamwEcI1XYENaMFO9b6vSx4g4bKBP
	WcxZqgK4W1CX7yYupqUwQ7+pZ3Q3SI0AhOWRswI5XdDYthsCjryMDbEf7Z0CWDkmG1KAmzF2cDP
	FNTwP15IzuKyvlp2qnYbjV1iPcQ0ay0XONjTaSk/r82VIANnilBYcq5zc5QEBoVSCdhRlz9Qxc0
	ENqEUtqaamKmdS1Ez2DbqCdTSEZXHKfHANl935Os2/jeWMY0aOKkqeJ1u9Q+wv5Dvjk2pgBFAFt
	1JItm9gD9tu1UDww2P4RzF+ylnrfEfQjYuqVFL2xWYxzwT+3L7Mm2svfrVdPYcj4mlEjTaeymuJ
	DGv4fRx9POhxaOFrok46Y73PSF17TUZcZD0uacgTCseCK12D4ifRgChkRjm3VDX+w8O9+/+YIKi
	khR8v1tBwZsEykyrrXgDosHNxJEUwNG+pFdU9oGGetrC07geg9N062IDv6TKipCw6ZfuR3yvX23
	uzj1ZKDuYsGV2C47u2CeMePg2N/LVUH2XrqLQ8EowEOOhCtGfAThjqq4airQaS7dKPa
X-Received: by 2002:a05:6512:3a86:b0:5c3:a7a5:883f with SMTP id 2adb3069b0e04-5c3a7a589e5mr824338e87.39.1796733255126;
        Tue, 08 Dec 2026 04:34:15 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39b765556sm1734359e87.81.2026.12.08.04.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:34:14 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Tue, 8 Dec 2026 13:34:13 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 6/8] mm/vmalloc: report node count when falling back to a
 single node
Message-ID: <axf5Rd_hYEFnM1KU@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-6-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-6-6ebde19040f4@linux.dev>
X-Stat-Signature: m1uhkwrkqzmwg5wocjddbqsch9cudxdi
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D4F27C0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796733256-655214
X-HE-Meta: U2FsdGVkX18hAZBapi7/5OsJ+h7HWCEUto/z1uFbonensx+EtEnCCLRqj1/EhbSa3z7AL2thlwTmgMunJXAzlh6Y3jN26RuoeLZyIP0v8g385FJtHMw1J2kbVoWLRYXVPyYJ+W8/g3awXdVCfbXCAoYchskmf7QYZp3wlA1QhaXoGDBuKVwvij2REQEQvIblwBhnB7Ln0zmXf58uA9vS7bSOq2rVe8BteNRAs6eDlXuss5NnczGh7qOWC68XBTU7HTci+OM4g+T6OI6F39p4YHotmS3o92a5u1rQPYtx1wa04SUh+kCm1CS5/wxyFUwEjd7h6PCfFgtTY6HV6QjVcKcj44t4nsXLOHKOJ8b29sjzQE1AWg1zHEJHTT1Nzeybo3L0geXlGUNw0e0XDz5XeCTsXjTFSgnCaWN7+DaL0gfmBWxCeOrhxuLwLCWHEbY2UDb0SxazYZiLZifAJigL006hh37eaew3AynHcpW1qoP3PDuE3Qm0fU86R8oZ6Il6K6j/TrxY3jZvxlcuSn0KSmX7SWYFZQ4IedMVLZrauKu/sQIXZKoJDmj0b5G0gR84LSDUGPQhbGW7PXJzd2Cn8vBDwcociDaHz7aA2qg0b9g1/7D2aHhEQay38dCcHyUZ/cIkkcAdfKN0mO7T4wYPvYNA/y5hvb5P1cKVdItVYVQMhuq1qf6++zZVRg0+g7Xp0TTwHPcKMgeM2eJCJygGH8AOh6DNXWYRoAM6hrh75Jv0VxKQDqCBo22xQVOz8dHZHpmkY3ljK8SCeQUJ4ye5UGbqX4kAG7hEte11EszqZUU+Id/Dp2lEyXog5D0umL1EXcxpKNmxRCpsumUD5Bokwl7UzLI4pMdP6+YJsRlt3ZHw1t1j6Mi9BEJfmEH4VMO8NSxRePfjtDPpF0DE+Z05jKUe2hCsUImHvMbdfiX4Dpaz9bZNuZ4sohN9SZ8gqHt4xjRHaPd0CNdwBKnulMB
 NFsfOZev
 C/0FHyg09aDdKwoiDmCpg9ur5+zkwt40JJEY4t1wykwQ9anthgKh8I+98DvIzjx5sK2v0oi34munpAI+0XVKC1yZZusAGQeBOXhW2YHMkteTVxT1hZwUnlQPvlLp9mgx44/ND7C7YR+ghCbTR648iA1vjlrv4XDJ3Z/rfqMfVNyxsg19J5xguxl10O7teSjPqpCLytC6iExD8hmWlKEWmvgWKQHCCH6YgDE984MBibsmO+C4rzy4grmjL4r/PQZSeX0+MJD6zHqLfeIvV+QJhmwKO3p+INjwRkYbFdM9Ud0NiYZB5wJLgs8qHlvSLe4tXL7YX49/vCOGPzjARD/yaeTCVo5wbL2X+cmnjK9IrWploJv5GOk57OZddL6GqMLjw67ib9pSjt3ugPxFp+YnDg0HFqio6U/N7xvlMxBH+rdAeGQUpLVHCkHg4yR/wLWAYW8r4b2JwHpQUJ4x6nPyUNBol/Ay9qQQu2nSFjEjivAAJ1wCFEahsmdva8m0mMmfyrV84lT+VcMeF9UEP/oyOehJwifsatGjCeRQrCZiaEWN/i5qusS32wyFnshbYMTOJagS4JiLp8bOPMpNnd2DdWg/gv+Vz7CPbpNVjYAuR2QKdq7yI7eBdqSnUEJkMI+7X+Ztgz9ONregDkE0PrTFanWBK7631xpalIFNjQ60y7OMc/BaEbZYuav3QUVdgxgZxCZ/sggutb6D5MWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:22:17AM +0800, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> When the multi-node array allocation fails, vmap_init_nodes() falls back
> to a single vmap node.  Report the requested node count and the fallback,
> and downgrade the message from error to warning since the kernel
> continues to function normally.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---
>  mm/vmalloc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index e24d04d2f4a0..03cce37466d1 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -5701,7 +5701,7 @@ static void vmap_init_nodes(void)
>  			nr_vmap_nodes = n;
>  			vmap_nodes = vn;
>  		} else {
> -			pr_err("Failed to allocate an array. Disable a node layer\n");
> +			pr_warn("Failed to allocate %d vmap nodes, falling back to one node\n", n);
>  		}
>  	}
>  #endif
> 
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

--
Uladzislau Rezki

