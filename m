Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C249606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AuEkx1bl
Received: by kanga.kvack.org (Postfix)
	id 14EE46B05B1; Mon, 14 Dec 2026 00:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FFFA6B05B2; Mon, 14 Dec 2026 00:20:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03CAC6B05B3; Mon, 14 Dec 2026 00:20:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D21856B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:20:01 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 71D511401EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:19:56 +0000 (UTC)
X-FDA: 85541436792.21.368E0F1
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf14.hostedemail.com (Postfix) with ESMTP id 79DB2100018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:19:54 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=AuEkx1bl;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797225594;
	b=KbRw1aHroGREa5hKc8KbDnxmBRORLg/lc0TwxU/k1Px1XhIj47F36tbWJBQlCwZ1oRKkl/
	JuVATRCyrLlg03ufB6OLlAQbwlnBCewnqNU69liwVDA3o9KgeCH2VqItHLhnFCLo9LQDEJ
	wzbKj0HHfkCFiau7enJz6zGesdrGBls=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797225594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3EXT040oYSoK37BYE6L/h4wHZe/vZ21o4QgyTYDYQ74=;
	b=dwAZjdxycqLeDWlVwpBnXugZeUB3x8z3+ueITBZ8og6F2j47Va5jRRDCfQ/TgL5zImsz46
	+HKG4jViiUoNHEc+a1HKptCyDYuoElxsits0AxtUPgsJf7nite2Qe6m0fSJHp9CXczNG79
	5O+Mvf88XiwxQ29PvQ7BhrVTUDWf3DE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=AuEkx1bl;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so7456614eec.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797225593; x=1797830393; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3EXT040oYSoK37BYE6L/h4wHZe/vZ21o4QgyTYDYQ74=;
        b=AuEkx1blfB9jkARj4EiJvlaIlQ9boStVtZaFkMh219+FB9L0uQ25tmTyOb++/CvvIw
         q4LGFiP00wTgr5U69ZGtn3FQ6ELeR/LvGN7vqBjWepgy+G0NsQQnIzOXQZL7MzXJYwrp
         5s22S+HMYBjLM5vPW7VIE+1PhKOyfnEVR2184=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225593; x=1797830393;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3EXT040oYSoK37BYE6L/h4wHZe/vZ21o4QgyTYDYQ74=;
        b=ZJg5ZwFK3aaODybVxt2l6yIXQdhH/8aSFNs8p8c+07ZKly9Lb6+3IbV90BGTCLpmXA
         M0C1Rm1FlPrgwKllC8ftz4ST2jWaceKjrheJH0SXM+4lhvyoNsLj4r37wGGDVUPkG5s/
         ucBIZ8ba8X9McGB+zXsJrt4y+cFRgmdA8kVz56fEJLEGhfNWFi17UewcK++j5MXyjIUp
         wZqP+cldV4E6eRFp/IlVdn2UgPMCpIi5h/Fo88ZaNx03geN9+PNf+zmQTXci5VGACcPk
         Au7V9YAoh9z3XbjesiIIZGhrAJZuyoNgaswKM4GGu0gI6/lkBfKT4h5Wc9KWWkscU4ys
         oCNA==
X-Forwarded-Encrypted: i=1; AL+hErGT4kumfGRDAWjXQ2suu1NLloc/rOc3pwtYb4D7H7hGtsZZo7Rhps36uctGHBanzn+sTdO7cMnr7Q==@kvack.org
X-Gm-Message-State: AB4q+uG6XMB8wlGqiKRQ13hdFIgjhAkKfsyxbtFumuhH35HZqhTew3Ae
	FnatkVLRAPYFH0GqXlcQ6q200cCvVLh1scgH3gj/grebsYkQbtKrThK0EYdpk7CQ/A==
X-Gm-Gg: AZFdTZcdcyptsN16jqaI9GclQy8mkJ/c1407Aky7FGFJv7tGGAstJLnZsHGTLahcZWP
	E3LmgkOX4w0WUehGi5vi/9AE0kSPUh0LHK1RfGilbdFPft7P1osUTnlBprfgg9HwhymvefK14T7
	m260h4fTAezPIhSDPQiNlAUXR/peXLhxCt4Z5onXF3L/2lnXRdXSkXwDHf0W/a6uOPjWQ3nhEOB
	mpIrb1wtkhRujhxEQawJ24GS+ZR0/XtkHBDn5u567Ci5Cuj2dg2AseE4QodEJm1AsvBt7wsPwZo
	tSAkr/7+KAW+Zdy+Yy5LbGYg+BPFY0JCJarmcwnD2j1Tvf4U4IlN1O/6WQeDT3wQSAImOQDWiw7
	2COt32cznllm33/bNZSTafpw9njfF7gAW1wP+ypXjov0AyIppBo2IKzCcs01WyOHFO7KQkn2CTe
	LqpvkRBJq/WwtmoA6gv/aqND1n2FJvpBRWgWa2P7/1bS2rlCituRQNx59mVJpgwUOB+3GDst351
	5qibpWhdsmO5whGu9CzPG+AD0sLMvCcHO+pycOjOlnumWOYq0RWTfmRjN/4Mg1mGH6wHznGW7hQ
	ze5HlhudJMgEIkNK8a86fTvkf2EWxwV2UBWjg4tGBIZJ2D7YhV8vQ8SVclhyNmthPII4KQ==
X-Received: by 2002:a05:7300:730e:b0:387:2030:3894 with SMTP id 5a478bee46e88-389fc981476mr7040483eec.35.1797225592950;
        Sun, 13 Dec 2026 21:19:52 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:5d55:2fd6:29f8:aa30])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm22955565eec.22.2026.12.13.21.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:19:52 -0800 (PST)
Date: Mon, 14 Dec 2026 14:19:49 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, David Hildenbrand <david@kernel.org>, 
	Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
Message-ID: <ax98Bvw1etDItVC6@google.com>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 79DB2100018
X-Rspamd-Server: rspam03
X-Stat-Signature: bze33scz7h5js9fws6gpp6zef1q5btwt
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797225594-809808
X-HE-Meta: U2FsdGVkX18M039TWbWDCjWtdR2Tx786QegSN820Avro+T8V0hcdOYS6r6OevCJjOy5hYaecTN/ll1WbeD1+hVjWoLr09A+MD+DYxLktVDxBQzmtx8gI9Fm2SoL24JLqaS5Uf8xQ5YTlVjrkBvaRgq1Hmpf77nw6BXqScpgp0n510+EUTKmiL8/QEmjF5UDIigvmIbIYi7eyxhCFGdw8P40zKKUzFz7MG7KtAXsDzLyHiUVeubCq4YpxP+Pv3dv8R//xK6ytztW+DONjntHJ6HB6xPjEw/Q1cFjz3mngSm5tvLygm92YA8dN3O20urGzbk89upqsI/hdtde5ICwgBZ9S4VckQ/4sZeL635mnA0hFEv7LXNjR50BVd4sDA+VFVZotQ+hQ3yy5QxLwAO7EAQbAtPeqzt0dhPKT6Y/j8S4VuIG7T+8Rt3WDF+2hPB8e5x6Wnc8uvxBjhOX6icv6/wh/gSeh2Y8xA7pJJS/Jpzr3LBdTl5kbvP4KNBdzF6yQRTJnveR/qFLIAAOCsU1Iw77dKsiJdaHn+uzzHNl8wRzCs5wIg9+l+s5RjQhoQfAiFsC8SOWPz2UoUx0PW8xGe8twIr3WUfkzU3ME00asnEZzqidoE661niXFiWJxgQbMxKSnDOJq6u4cAk487QqamcrVvXD9pHmPkZwhNlxcV4+LliTi6tX06XopoJmg6F7+pW91kJLfWrj/RRG728VwfyyXHLOmi2noKCmqr0Hw0e85fz3ZjbMQyzjNClidwJeZzzZT661nDDwCKWOx1wDl7/q9BoJ2PX5CSOlACXX6Aw4U1QJKZIpnZnsI7ngf/6UEwK572bxG8pQIbHWtt9vRfKhfWSmlnb5AusmxhZ0uxkAs3BJa1TJz2wQon0t738taEaayXs2PsO998qzjfIDByLTGmFxPD/uHS/hDMQK5/ghpUiyQ8Xx9l4qP4xS5nrGpkDt+XydCdHh4c/wU9R3
 qd+MR89H
 W59yycKOhb4mSeIICMZE36mzsd6RyzgYVgSb+71C8yiB8r2t9JI4xY+16lPZ2A65iipLF1dH7YnIgQcX8qULRO2pTLEnvsJ1snTWhdPHtflXTsnF3jzv7/8sEs1BHEOQt9kso0P3I9lFA8eJwuxq1i2sSEr4FiWnHcfLCbvM0KgufMP/MwEdkdEUR5FxnuJYUC597Lz0mf4OknATKpOVvjji4vhFfBuaxQAdX6M2DaRKcnuMJoiGy2p5kQ+UobHNbEtCQjXncYF5kMXQRGC+et0/njDovt2UdCZipSZ6s/cp2V8UTeQC3KIkwh+vf2gNlp3tJn/AkxY5Kmsg7xiQLF2H/9aHlZ6qpiw2Cv/MFzWnyJLNsWwz79ZHh+Nik8lFbcAJbVzBFsYt2hixKwvq9YjVRW+BVibMIw5hBt3PXAyU7fylyuRAZ/8goKu1H1VxNvbn/4+GSGbEnbMZJff3+JCDf/9hkNmu1DWpWvG12T5Xyp+O6HY0JzX34eLwKftgHbhOkpP69dxNeX0/ccCYftGBD6enTwfg9+/PA0ehAP6EE9Cwcjy2EjEsF1fHh0kUHINATn5kCFEGZ2C5jZM62jI7KR9ygIYcJFG0Pd+FX8nE4bAKaXADAvVluO/O/ptPAT6K7b/Cr7mo/u+g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/13 21:07), Andrew Morton wrote:
> --- a/mm/zsmalloc.c~mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered
> +++ a/mm/zsmalloc.c
> @@ -2376,6 +2376,8 @@ static int __init zs_init(void)
>  		zs_destroy_caches();
>  		return rc;
>  	}
> +	/* A page isolated for compaction can outlive this module's ops */
> +	__module_get(THIS_MODULE);
>  #endif
>  	zs_stat_init();
>  	return 0;
> _

Should this be paired with a module_put() in zs_exit()?

