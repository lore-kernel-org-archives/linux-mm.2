Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2F36606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 06:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f7FlDAo7
Received: by kanga.kvack.org (Postfix)
	id B3FB86B00EF; Wed, 16 Dec 2026 01:04:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC99D6B05B1; Wed, 16 Dec 2026 01:04:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96A076B05C0; Wed, 16 Dec 2026 01:04:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 105DC6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:04:49 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8BE2D8093A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:04:48 +0000 (UTC)
X-FDA: 85548807456.05.5442EFA
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6904120005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:04:46 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=f7FlDAo7;
	spf=pass (imf31.hostedemail.com: domain of jgross@suse.com designates 209.85.208.45 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797401086;
	b=IafTBviZ2BdMWhvgurDiBR5JkcyqKdMrNy/c9PrZZ71pff9N44v1MEiQG3S6DTwg+WOXd8
	NieiVukkjDVGthBGNlSej7rhk4Sjht8y0Onls6+Nm0sp0+eSiD8695Ig/QEgKdoFabnZYC
	JnqXsldb7Bzi7od2VInJSnytPtI7jwI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797401086;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
	b=HAANM0UPRCot2iE9aQ74vIvhr2hyHEK9e8keSH1iyQg/EPx7VG7WiGulqdFHAqbQHtY4J8
	SssTeCsLpGesJV9WDYGNupIaHDfjTnMV8m0VhmiPX8OOjAkbr773u29YSWqTL40jqCR7Gz
	vn8SzFILHk5IJbYuVoaWriajZ4Snwro=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=f7FlDAo7;
	spf=pass (imf31.hostedemail.com: domain of jgross@suse.com designates 209.85.208.45 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so2542425a12.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797401085; x=1798005885; darn=kvack.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
        b=f7FlDAo7BOFI3XuFFdRUZoifoRC8cSdl/XyF+2iPddgEOuyr3qJVhWdDGWGEW5lmZM
         DEJrEfOgjNTQ42oUN/rEGsMghmNdtsTgv9U9uZPeZbJovnKZH1d9JGhYfHiDq3Wld9lO
         6GQ4ucvPlVqG09cKYeLstJIMBZ1m69hhH9HkondigOsWyaJzLOARK7oMZtIRJ/J6FimH
         QWms2RibQiBifChmB3VQLe9kGUSTcCHEclDv73yyNQxz7oXaIW2H0kqLD3iuIhiw/R7b
         Z1jHksOsT6q/kcnzU7DmrpWvM8QDU1kxWoeDt9Y+dn2F1p7jFxHHIMchbrduG7WvXlCZ
         HEGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401085; x=1798005885;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
        b=qsaNfqMQokWzRsxs1rUNc3GNh4gwFNnZzBmc8p8qktKMcOOwzNAwzkNjPy6+zKSw34
         LFSnBENSg4YUeOsprV4iQVV8MLoftVAS+UZKv3JQKahFEsFExhseuowWkSogWdaUYcR+
         Rt2d9jKsF6Z8x4Not7HrrT5aXzk45Dianwvr9DjLNIgwLTNA6MWw4iJOAZopwDq7YpP4
         qz9Yk0Ot+X7XRPbxpFX/rUVE3c1P4nVZOrDGYgiWO7Z4Vzcdb9tP2l87MZsBFzQdNcq2
         1Z70uwNEGCqRVlX/D3dDjGqb4babSYmVQGAxfZe1/UH/Oy+9Mxy1hDXjmLY1zdfIjAOV
         lnhw==
X-Forwarded-Encrypted: i=1; AL+hErEAVvIateO7rxy33YVHyrO+QMqAcY9X6J3Kbxl+Etd24mJDrrP6FNHOoAmrlhfJN2McYmHKS+b76g==@kvack.org
X-Gm-Message-State: AB4q+uGBtYYwBeDCdkodlQRjzK47txUXqkIAQdsLZXUk0ffHNI1F9zGq
	fdG+sGaSDe10z4bKOYLDapqJzs6o4cA474LUYrUw3wYHywvnUY7XnIZEYzVuHr2ZrSg=
X-Gm-Gg: AZFdTZcLllKerso0nNLYjGeGr2+/5XhfQDLaA1rj7vhF35LGR69plGqNQJG6XaFqAhQ
	WTQCUu+NdLY9N/lGs7+9yvQlVrWkKDWo9rV5ESOrmRVx1cdLJiw8uaQhXFGbBzK+T6pFwuLL4cq
	jahqiSXUbeE2nwDVv1GH67N02hXsp5ZfWu/XjMIAtzG4bMpyXJA/FCK08AB2CdpNN+EOHVYkj6I
	p9MQEEbKVpl3RNTbicunBp1jMHqGwtvKJ/cLscKQRuKj26XdZ9OWPsv6Wyzz9p/y6ZkbgksVZX4
	5xeBztUiA56phimFVDsbZhoehCRW5hwodgqtqAJH/znzVM5LQ7b1/IwZOWdNjywBbq+zuSXVNs7
	7zBm1MnlfUoOiINl6fMPdxkp3yxAYfvMvstz3vRLO+xLnyiSqy/Z5zZG7FpaOv8mDm4nuYtE2o/
	QdpiXdrp8YiE0QCu5v7TnqIuwh8qBSGwg3TNuKieLNrDJbPQYa2nKHjz+8okVAPJ5yVudfIMzk6
	jYLAUtVry1hAtvG609cYlkh3s7VhhUPLYCSsTMXaWGz8MCw4ODxLv01GWtzRczKZdK5H/hHzBhJ
	shC83GrkRkkrkBfAS5OHoFC/ZjAFDEjNAF6Nmf1VMgQOqMl0n3L9sewhl4G3q8RtEgNiPXO6Mpd
	Wzz/fijddAIPsXbf3x/TTzvUHCY81MXFTNzflNyojpMvMZkGgKvv18fDnmQjB89vKShjJ4iS4
X-Received: by 2002:a05:6402:913:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6c9652dee8bmr720604a12.10.1797401084770;
        Tue, 15 Dec 2026 22:04:44 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm1460315a12.4.2026.12.15.22.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:04:44 -0800 (PST)
Message-ID: <eef3de2e-6bea-4a7b-9a15-e75928e98367@suse.com>
Date: Wed, 16 Dec 2026 07:04:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
 nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
 kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
 jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
 david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
 linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
 zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
 vinicius.gomes@intel.com, vbabka@kernel.org, linux-kernel@vger.kernel.org,
 peterz@infradead.org, surenb@google.com, hpa@zytor.com, x86@kernel.org,
 dmatlack@google.com, tim.c.chen@linux.intel.com, kexec@lists.infradead.org,
 pratyush@kernel.org, dave.hansen@linux.intel.com, rostedt@goodmis.org,
 gmonaco@redhat.com, mgorman@suse.de, graf@amazon.com,
 linux-edac@vger.kernel.org, liam@infradead.org, ridong.chen@linux.dev,
 blum@kernel.org, longman@redhat.com, bsegall@google.com,
 srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
 <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3YQDzyr6e1M498LR8heM5hiZ"
X-Stat-Signature: 6fpi9ejec8jerixo3rgr1a9easy353ir
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6904120005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797401086-995285
X-HE-Meta: U2FsdGVkX1+nKLYDdDUDKk1vX7ap8D3UAJbmV8oSqYrgxEsSyld07xYCjkYqkKDdwmEyyLZj3t1efTMGtBPpGfTMNysYWYYfCaBG+cvLo9t9iBTjBr4PyePTd6XTeF66S664nDNVM2XkDsRdutgC9DwvM9BbMspomgHC9sBrSl7vJAxmu99rcEnRk0OYkav4Z9mAmlP4KWBThjU+/EWXI0ojcu+3O3+L+/L5SvcJSDkoGh++VrsXRuSuheAGP/Vj1Jo2agbbN0q3TnOs7QHq9/B2U6PGCQziIEL6uFwjzshfhIiTWdQzdvHqT+SSQFYe27D9rSaKd1FqMxa5MDkXNawS0AIG/tX2YZlweKW6RRDHHuY8YSq0EFRqmJNpdrzpqIFBnEgl9TUu0fvIpHGGBZSdVoxzxZXjFrahSnEWAYrQhBq45V5x5x602+M1JiXf1XyfeN0VN8iJf1MQmfTSMLIpo22Bv7Q/DU4rTYl2CXwMjHJuvryRt9XQFd3rOhpAM+kiyzGTRKt8MMADqbUgstzhcOb95QMqrPde/+ctZOksoaTKttt/KtlsKB8/3oKq1nUU8SR4UB3emIYlJUP6kYZV6vlX8FwfuZ3JcebWevSv8qO6eslncGoV4BKRN+bYeB/vhnoYyxu/5NzPHdXhkGJDfZs6MidDop1h6ozga/9BsGM9izsq73eXlQYqu8DXwkW9ggWde/DX2HAtZPxoM17meYtIF7TvMEq9QlD4y22YXyzYvlj5rs5Qaf8S6Zj50hdo42Q9HQYLsXjbtNo+tz+WJPR3XP0mhv+DPKgZwbLDuGlFoxvuVQZiMt0WHbO3sQaOQHtJ1d/OCA65r4pqCIViHLli9SLCyctUjA6tprJZOCPjdQADxknKL2YXYKDLDGXDrZKh07mCLKobD/YE93c/wUKaNE6NVlbyB5sqPxXx+u/hU50wzTPVh5104bcmjxOFlaMyAKchudiJso2
 xaEQbdrN
 LBsKK79CPt+eYpDX8lcLv5R10M/5cv86ts+CZF3umYNZvZBW2MsUZ3Wy3qDxA1z88fnNABJlkGPczkZfHLSxPu4VrNIi5vo5mYTrJsIAsrJsPyBVpTSOGfacbLf4YPBnOgqK+cbx7/ZbWtt26nEwxEpRwKgWpQUkNMJdQYBsmsLDMOQE+dQnpfuvgmo1oY+Zc+UvHKhOdNg4GggKgqsKm2XK0esfYvtAYmhrBCfy94ek1wiRULhyxKk+/21U+Nknoeu2JREsfGl+aLMLLE7fKDXWLEHhexfHcyA35T1Hykgh21YQbTNnxlcHeqP7GW8g3nQCWEF1Feczr12UMScRVs4Gwt0CAB6K+X+koATuNizc/8AKooRkOtBAkitCd4YenHUKaIYab61DrYdsb1OrpVXFdZitFjfbAUUUNzdnayy1HA4kLpQLtgpcwQ2arnGlBZBgOrDpErGLcxbfdD/AxMMiAItuDn5uyUgccUt6agbt5hvhusMEJcJqkfgYlf8df3v2kmkVDsQQ/CPFU8Zj2lJQJUHq+nLf8e0JS6jqwLS8Ue9i51IKSpZPHuVsFsYijVqK9DYsKOLe8BLAZEjInt15jxGbEFeWa8xzXaNX2hrHPO+1hSCoQPni9QmJ3x8KZtpFdG3PTiW8g4JMJ0Imx4wfWqGfxEVkzYeATzLawhxyaSmOYBiz7fCkOQjF1sxjvM5feCyJ8COuLW3AgjuhFz2uaRQ1c6GCCeUEKjP/GsXCE/VIPOC/GwPykcRpSW9EiYOsmKwchr3ivHNj712gjxy4dz9NrRdz/tQ51fxE9XMIy4xD3QB3CT0u4JJ46aISsSJsMbD4mbIEYd3uJ4X4DcTTkz05ENWsgC6apNhoDzkjedwtUuVDVZsk9wYX7Hf/HSM7Oi0wD9UTlbv1taeBMfrg1QOX4xbZHkPVwJ58jHcAeCZUfw3jxr+/UUqD60xJDAYlYKPGyclI/N9N3vT0uZ39LqCuD
 ZA2/B82D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3YQDzyr6e1M498LR8heM5hiZ
Content-Type: multipart/mixed; boundary="------------AxTQDDI3UTwQIFMCZdEx4OIP";
 protected-headers="v1"; hp="clear"
Message-ID: <eef3de2e-6bea-4a7b-9a15-e75928e98367@suse.com>
Date: Wed, 16 Dec 2026 07:04:43 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
 nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
 kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
 jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
 david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
 linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
 zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
 vinicius.gomes@intel.com, vbabka@kernel.org, linux-kernel@vger.kernel.org,
 peterz@infradead.org, surenb@google.com, hpa@zytor.com, x86@kernel.org,
 dmatlack@google.com, tim.c.chen@linux.intel.com, kexec@lists.infradead.org,
 pratyush@kernel.org, dave.hansen@linux.intel.com, rostedt@goodmis.org,
 gmonaco@redhat.com, mgorman@suse.de, graf@amazon.com,
 linux-edac@vger.kernel.org, liam@infradead.org, ridong.chen@linux.dev,
 blum@kernel.org, longman@redhat.com, bsegall@google.com,
 srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
 <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>

--------------AxTQDDI3UTwQIFMCZdEx4OIP
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTUuMTIuMjYgMjA6MTMsIFNhdXJhYmggU2luZ2ggU2VuZ2FyIHdyb3RlOg0KPiBPbiBT
dW4sIE9jdCAxOCwgMjAyNiBhdCAwOToxNDo0MlBNIC0wNDAwLCBQYXNoYSBUYXRhc2hpbiB3
cm90ZToNCj4+IER1cmluZyBpbml0aWFsIGJvb3QgKGNhY2hlX2Fwc19pbml0KCkpIGFuZCBh
Y3Jvc3Mgd2FybSBDUFUgb2ZmbGluZS9vbmxpbmUNCj4+IGN5Y2xlcywgdGhlIEFQJ3MgaGFy
ZHdhcmUgTVRSUiBNU1JzIGhhdmUgYWxyZWFkeSBiZWVuIHByb2dyYW1tZWQgdG8gbWF0Y2gN
Cj4+IHRoZSBzYXZlZCBtdHJyX3N0YXRlLiBTdG9wcGluZyBhbGwgb25saW5lIENQVXMgaW4g
c3RvcF9tYWNoaW5lIChhbmQNCj4+IGZsdXNoaW5nIGNhY2hlcyBvbiB0aGUgQVApIHdoZW4g
dGhlIEFQJ3MgTVRSUnMgYWxyZWFkeSBtYXRjaCBtdHJyX3N0YXRlDQo+PiBpcyB1bm5lY2Vz
c2FyeS4NCj4gDQo+IFRoZSBzYW1lIGNoZWNrIGNhbiBoZWxwIGF0IGJvb3QgYXMgd2VsbC4g
T25jZSBhbGwgdGhlIENQVXMgYXJlIHVwLA0KPiBjYWNoZV9hcHNfaW5pdCgpIHN0b3BzIHRo
ZW0gYWxsIHdpdGggc3RvcF9tYWNoaW5lKCksIGFuZCBlYWNoIENQVSBzZXRzDQo+IHVwIGl0
cyBNVFJScyBhbmQgUEFUIGFnYWluIGluIGNhY2hlX2NwdV9pbml0KCkuIFRoYXQgdGFrZXMN
Cj4gY2FjaGVfZGlzYWJsZV9sb2NrLCBzbyB0aGUgQ1BVcyBkbyBpdCBvbmUgYXQgYSB0aW1l
LCBhbmQgZWFjaCBvbmUgbWF5DQo+IGZsdXNoIGl0cyBjYWNoZXMgd2hpbGUgdGhlIG90aGVy
cyB3YWl0LiBXaXRoIDY0MCB2Q1BVcyB0aGF0IGFkZHMgdXAgdG8NCj4gYWJvdXQgNTAgbXMu
DQpJJ2QgcmF0aGVyIGdvIHdpdGggbXkgc2VyaWVzIFsxXSBmb3IgdGhhdCBjYXNlLg0KDQoN
Ckp1ZXJnZW4NCg0KWzFdOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9sa21sLzIwMjYwMTMw
MTEzNjI1LjU5OTMwNS0xLWpncm9zc0BzdXNlLmNvbS8NCg==

--------------AxTQDDI3UTwQIFMCZdEx4OIP--

--------------3YQDzyr6e1M498LR8heM5hiZ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsiKfsFAwAAAAAACgkQsN6d1ii/Ey/A
qAf8CNoqCqcP6hYPwf6D71kk6alFEZRFDlUcVqDB65RXRbKoGiIKA+tSjqzlPfHglnHiO83TM0+s
iaDQGl+aqk3lJlg6tlq8fLZ4S8cYcSR3afdvcDwR//8aZGBYSbhGuJfRoAJ2BCDah4IwZeQtbQMp
AIWFE7xbqyBAlAqyxSvyROlfGKOzdbPQX5Kj0mEQMdJTR5RV0vfqlD2oKiAtisGeFu46swiJwzP5
RmUbT2lwrRpHi7alLBtYXCAvZjFrhOc4dpWlf59f23AqhPGnSAh4Vx8FoiAUWKH8yy0OW+a8uon7
a1qe8PBCVDExkP6hu1JTZqVPenapzywjO2RwDCDOZA==
=wNYV
-----END PGP SIGNATURE-----

--------------3YQDzyr6e1M498LR8heM5hiZ--

