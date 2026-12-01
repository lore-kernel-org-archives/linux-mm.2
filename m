Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEF7C606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Ygrxv5AM
Received: by kanga.kvack.org (Postfix)
	id 2472D6B062D; Tue,  1 Dec 2026 12:08:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21E9C6B062E; Tue,  1 Dec 2026 12:08:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 133DF6B0636; Tue,  1 Dec 2026 12:08:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D38806B062D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:07:59 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 602F9160F42
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:59 +0000 (UTC)
X-FDA: 85496046678.04.01460FE
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	by imf22.hostedemail.com (Postfix) with ESMTP id 23E37C0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:56 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=Ygrxv5AM;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.208.178 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144877;
	b=C6Wp5WMItZloxFpDpRhn1veD5N8GJoyvFwB6M8ASXVWatxiuNdt4ektWghB4hbEmc+eTkB
	FX3sQdRZVCyrZIKWRsLpTlkK5gXy08YXvWRZ5HtLFmgF9CJU+Pu3uQlP9NxEl1GdznAww6
	JDxPBviQYUa6+iOxFRyv9XK/L8TXQO4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144877;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
	b=TFspsDtP/Jth5+FbecWn0TK7+5MutAo/4shNX9wTGUecRMFAY3jgnfbYF1/Dwz8ZzfGsRx
	kfVVwvSHLg6g8DSwBZsWt2FLvKpLqLgidhrgHDcSPUtCQBsyAEBJPa8F75j+KbApseFK/1
	9aXdhUgHM1mpJ0O157W7yxdoQhmECn0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=Ygrxv5AM;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.208.178 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae6a0ffb55so118531501fa.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 09:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796144875; x=1796749675; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=Ygrxv5AM2PzQGy+sXY6kfdGkZi8oqqslixyAOMZ2Bv/49IyPaz3swd+eDql1B978Fp
         Hi0cqLR1MAr0TdN877v8pkZJveVPPVjg3bxKWyzPqKJU0HxLHIv8xemBs8Kh/vuij23P
         7m8qi18Y4p0Z6GIM0S0k2gVQLeMK+cAnjRels=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144875; x=1796749675;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=SPTOay7tBGVEB2mGfNg/9am2rgQypRYqf+mf0/y1s96NPW1/riOgYQEiCxykMU9Spj
         Mtht5XEJda3XCTvJ9/fmuigLqjvxWc/3Y8JHLbgew+3UEBxExbTM/9X6cTS9ejPjZ9XY
         GimyPt3HIYpbWH63o4Lei+LxI620snYuSkYHfc3FLAswBfQmuMPpGwb1fo+mWARne9Ni
         y1Y7MngIOYpo/2WyVc/EHwRBQtEtuvoXIFmyD25xaK5Eqm3dg7bWBP04QysPgDq+mcQq
         6VMw42HNlLMxNwBPnsaFqWYFxUBtZD9lyGUN/JrkiPpGNFHpdzpaIBSf6loob6p8nApJ
         qYSQ==
X-Forwarded-Encrypted: i=1; AL+hErFRgx9AAIV3trqtWimWJuFRxgxO1mqR8Kk4Gy4GpE270oxUGouh705PtkTZ3gP+pSeZT3C/9/YtTw==@kvack.org
X-Gm-Message-State: APuU4Z/HYAlzZ2bqptEifimdEpEwwi/fhAZUHVTdRjuse85kAz0uGYU/
	AteUq//pYNmIPA8fOGH9jUPXbFXiJnfZFL/3rg2BGajpCZATFQ+bHpxlzY3ZGwWytlpUUrZFI29
	k79o0mR4=
X-Gm-Gg: AZFdTZee03Wln/ZTUFjjZQvZMrKe/vWlDTSjutsWCL/10duQapexbbqkbio0iurBUUb
	vRraylabZvvOhp3uuSA2lmUzhJ0n8P/3yw0IC2iVlSCatlYl6u8iK0lludfWrabk7EWNYq00Egu
	fbMHJcK92Sof5ryMtRznCHrFwDBfI9CONHimFkT5upzkQZylcWpaYvhu/rRJz7hmgtKsbqzOTK2
	JaTQZpknMLouzEWfN7SOX/52Stujo+EWeoTqE781ZT+xOjhKVlVmUgm7IPJuUclKaLBnOfzh/AO
	7qIf4gNfOdYg5MwFmierZ9vK+6qQ5SAwLGXSGF8DnTjZvs9DC/7b1rMqpo2oOpJg68atagymLqi
	vSMaosPz3Xufe96Ted6M8oeGCuJbFJCoiFTLj38Hx2FNjYznV6Zqde8ggfNcRyyIW1bsClCeJ4s
	0fKLwjRmjG2rveKKrPEm4WYy26N0a2wfunxqQM4PG5PGCPwmTYO9On0k7iVQBLIghvJDFSVyGDd
	R95VIW/cKW7cyRUDIo+9lrpONenffY1mIP6tTttyDvvVLAstDRP/DcgMgmVwQnGXVpSvOHySqn5
	0H4MvwE01vtB2ZX0Malb0OGy0Nv35GkcFxhy0ZYGuh3saOVwYywgVYwqBqtmZiQbiPkut6k9jWv
	M9w==
X-Received: by 2002:a05:6512:1045:b0:5c1:acf1:6c9b with SMTP id 2adb3069b0e04-5c1bc6803eamr11520147e87.5.1796144875127;
        Tue, 01 Dec 2026 09:07:55 -0800 (PST)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com. [209.85.218.53])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd064420sm9092611e87.71.2026.12.01.09.07.54
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:07:54 -0800 (PST)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51d016c75dso727561466b.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 09:07:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhZuxn0YjPmeHICV3TamHg9Adm/dJjse3itXJlu6aiaunNtKLvVMb2GmMMD6j7jRo4L9N3SPV0SQ==@kvack.org
X-Received: by 2002:a17:906:4fc7:b0:c40:9839:c892 with SMTP id
 a640c23a62f3a-c513a88a001mr2951081766b.19.1796144487380; Tue, 01 Dec 2026
 09:01:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au> <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au> <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au> <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au> <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au> <auzOjphJ8DWpXwUy@milan> <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 1 Dec 2026 09:01:10 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4YRFOIhFpTTTTHaTUqsgkpLv7cOUx-aLfi39RHLxJAz9mLJ9-N3eNqFc
Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
Subject: Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>, 
	Baoquan He <bhe@redhat.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Marco Elver <elver@google.com>, 
	Michal Hocko <mhocko@kernel.org>, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	maple-tree@lists.infradead.org, Lorenzo Stoakes <ljs@kernel.org>, 
	Chris Mason <mason@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Jordan Rife <jordan@jrife.io>, 
	Martin KaFai Lau <martin.lau@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: q1977zoyapmwa6rzn6snb6rtoi6kzh73
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 23E37C0007
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796144876-148630
X-HE-Meta: U2FsdGVkX1/Q3/Sk1UQpwT0x2MnU7G9Lqk2nra5EW3/ZUIudDHCoSPtDcrIrv8V881SOQcx3aE+yxnKXfh1cTxAnxtbAR3c85GoyFcY8uhbHCYoZbDSHpAO77yLCCrQ8dsm/AQwu+uHbGEAVkQ01pRJ3U9lpv8yXKVcmLR7+CX7rYiEpCFuFgiM9QVm6Tx40iHaqUQwogmX+pF7nXVYLAiRSfl8OeMojel1sEabewUPzd5lGwqx6QtWPrJtyrX9mTAZz0L8Ma0QIo9rb0Bu5nOLCmNL+93DfZqafRb7U2QEkJI1G9Qg1yG+dQavuQiYOlJoFUPLBkosNfSP9+5VxywrK/LsqQdS0vFekQdWzJYGq7H6JYbi395+doJwPUdtwQmoc5vxxuogfLXyoTSWC980VIOUMKCpMkxqIcbo3aABlz5XrbbwY1Ub04gtVy2iQo6zqH/thAKzNMXHAu8rS2b/yZmcfK71KswR37sQpr0dgvSNUY2HKy6tEAlQAc8m1a5ZQD/paOAjghY0G33OG7w86G0YV6ZhQoeu7tgbSHQIHPrqQR5nLQUpGPhmQLaXh/jIYy7CQE+sgG0EM8vfHj/OZPU82tbulllGW/ZA0zMcDQD+nhLq+YPmR5n8nLEOylBCOhchloAxPZ4p33YL5xPEDVXJAgnOcXM0WDxBSePYqimIhI8qnvTkanT1uy2i3GhKkRegnYccevXHjfX96ck2MvE+ysf5hcpw0YcxtXEEO1IFhyZlPOlB4dCJ3Q5rNQ07PiYYP8CXp39yoqsf0ktxlA4/oH2+8LGARIjja25XEMh/CCnucGjqoLdTYKdDi/htyXcDuGBpy4tAZHPop+VhzQ+oc4fUR4CvyavBqcWxT6txb4rFIgU6SUwulXFgvgrJQf24RKctd+YGAjnqOWv0TTp5frXTJtcaleCqC3JiFaOouUd8HuZBy6EnSThM7SUvQO/w6bXCOJKsi1RB
 SJ9KfEMI
 FZDaPzYKzrvZaI17iILK0Z86rgpUNtbkUfYabtUhcTKYWa4hC5ZzfJhw3haPCcI9Vs3SBla5vqQe4TonfnkpMxBPARRk81tzkwjboB1xZ5ybk2H4tc8UzQZ2MD5atVPUo79ADlJY+SUBLLL7jCTwjnep0ncZRFTOkhVDdaIPzuUl6Dty50tzhBfnXNdFLTuVy49c9m8gkPJNh9VCGHRCnwVsVTsZtYmXnUAkFMc1W+C5Vps7PjOtaIi03SnwPgc8rEtH9LPlGCdkN6p7XS3cwJhuvHHrkQXr1Sleq+9G+FzcghVD+9IAhpN6XPMGT+1qlLNi3DwMOWhTql9lUk11RkMDqltgIry3KMAbYMZ7HbwK/gqPnBxJHP+gsdJEhmwVSIpOFOJ50yCv34K8Zx+8QnkL1VSLqcBNC8jaf8w+1DwYBe5U2WdmRnr4UiNfrYBbYxRMh7hoXCU9Rk8LdFuMrCUUK8F3tWFDFZDXHeTveodPBNhGM+f+DgsiLVJGzedTg2A2TpkPkpRHtS/mdsLr0T9p24O+1In7TSPK3c/LY6/Jk4Cb9uLn1zQHeCe2eyvpjh9VMR5zDTX+i20hu+5ftiScUd4r91JB6hzElpUhTHlf8P0syykSi+elP5dTBL2znljJDGnptlf1I376TCUIH82J7CoCA6GWsHn//gY4td/4TLQbkw+FTlESGoE78hGvljwt2rWu0efJ60FI7Wta0+c9BnjGVXm9QveKH/5FcdiX8woa17hdTvJoOREhCb7dkQY8p14ZbJApSRfQEkeP3NOtECD9oZJZwy+a0X/cdz1WqVERBet7fFIPVLfw9qyoyXgVvezmZKPLjrVA7PPSPJtF0cu+bv7bkMWPw2eBAYu9SFBU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 at 00:52, Herbert Xu <herbert@gondor.apana.org.au> wrote:
>
> Fix the UDP path to not call kvmalloc when BH spin locks are held.

Bah. I don't love your previous patch, but it's better than this one.

So I applied the one to just not support kvmalloc in irq context.

              Linus

