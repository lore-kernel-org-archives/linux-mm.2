Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88BF0606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 16:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mDItCum9
Received: by kanga.kvack.org (Postfix)
	id DB7776B05BA; Sun, 20 Dec 2026 11:12:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D68576B05BB; Sun, 20 Dec 2026 11:12:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7E086B05BC; Sun, 20 Dec 2026 11:12:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A4D576B05BA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:12:24 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 29D5F1C4DAB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:12:24 +0000 (UTC)
X-FDA: 85564853808.13.2F295D0
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2A321C0015
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:12:21 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=mDItCum9;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797783142;
	b=DnVenWnwWQvG6t1QCEl7WY7v2kuDyY4BvVTWh/OEDdIvp9bP+iEcMMLxWbq318TdLiwo59
	bITmBZ2Gpa5MLOgRAyYUzCtkYmsZ6SrKL5YQWTpCOthX+zzP3nTfnYv5MAnbgAz9cue14R
	3s3Npb2tGbrel1FBtfQuEmr+yiH6eBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797783142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
	b=yMFC1rfcKXx/mAS8a9jeblvmFU3Xs9y7deoPKetkSF+80XF3iNbOQ44LQFp93Ez5xJBtAk
	MjKRIRPQx/H2AyJtZu7XI9FjWDd2cD2RBKeEo4UffyMzGAzyMw0Dlln/UX6wbGD5A73B7E
	oYmdke86HpKftEphngoF9/7SBz3Fums=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=mDItCum9;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so321367f8f.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797783141; x=1798387941; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
        b=mDItCum9+y+AOPH/Stmp7qjHRdOOZojrCzs23qLE8ZY8p/QpNsH+zfedJ6fx1NrCRf
         tr5SaepAGIgWx05maSnGRW6BxwS32TAu8jwpkqGJA1xIpmpQUM1FfYVDFiu+wQ0iHwE3
         Yy5GdQ4tNm9h3em2eC6xCUp6GyyrB+chWH35o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783141; x=1798387941;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
        b=su3FMiDAkviGITyNZ9J5jp4DTUmXij602TFbwPTOoTNKeogH1MLW8JjGVJJwkq5gfc
         ExMldETXUvQieA++otLpsxV1RVL1TEC7/MgC6j6qRtW8tr+wzr8yyGoaIaWgPNx0vXk6
         100rVwsWZrY1B296ysQ6Ce+wwiZf/pXFbOo2rwZzh5FujoIDXMpVXwJC31kEc6OMn5OA
         D2e2ePuIrxYQtIVNQjM9MqaN8sMcsK/8Ozu8hVCG3ufi0pSXWf8Ju0z7pUr2s1L7ZeHH
         875fUZeR2+1x/voIPENA3Vn8wwMpnU3d9VjkUFGKj7LywBlVXh29/W8lwYUly/Ck6+mA
         Ux0w==
X-Forwarded-Encrypted: i=1; AL+hErHudJPOVck3KlmmQHtC7T3ECy1+nfuN+0FCQ4ATAEm8oe3IZg/2QS62kp/5rlJL/2hCiFX/lizUbA==@kvack.org
X-Gm-Message-State: AB4q+uF0ryzn59tvjaoeJoV8U5g9GTnXsItx2LFT0aMs+r4PXp5iHv1A
	AnlGmcIzxQXqgeJ28o/7Iu7gzg9+X9pjS2gnsri0BZILLNIUyXJaFX/ByNNZkDK911c=
X-Gm-Gg: AZFdTZchLylbGa0+8non3AV3ULmZ14CGl9mPqSP/6RxfCCluLlTDCkLq+36yU0eb8/d
	XFCHcF+RPvkqtVypCcQD9OMCq2SxEHQ9RAKDWTdZvFP0vw+vEu7fu/oarJvrthpBfTDrmF7G4z9
	Gi8cynsLnmMnEqY/0/UyucavwHSSKTERTOCi1nFvrBHSjfe69BKFtE3LSZq43DDiERgVwRVY+HM
	gkx4uZhsoDl4GaDhmE4rlzAAeA6kCBwIlxhUCGpgphIgECmcCJUlq+RRo6akChibObsA/+Mc33P
	bJz5Dp70zuYYRJT3iEIkuzmBW/Q5W/WPR46m1ifnNYCk1ZgrvMhFwcizkHeG0gFvtr9SbBxQAOs
	Q0sr74FTcEA0c5MnpYBvLq65E4nvmwQh2ZXLIlYw/CGCNQEbMugA+2Hj4+Ju2Qb3g7qONPSy+PJ
	YkJwlaMi2oQhDmZjwiNTDkuBq0cn6ktv+RUDzzAt24hjhmy90TggvfHcVQLcpESN+DDcR8sdwAV
	BhTAwNtMXoPDv/kYDeCSKO27bKI2tkpo+O0r5DslEhJxYMlEXDi9qDgjv3nP+sJrYasVb4uyJgd
	CMp24bPvVFbEOdTAdMjIpAb9HmnuGxN69p/CTokw9U0f3buvfJntftTmpP2KSnubmm4jf+sLcxM
	OuQCRm3JGd5izaiEmpnDz+qukQPLV9BcExNFrvK3/qYYmxcXEo3yurPnKSWGRh1FOTXIw0V3Jmz
	z5nvJa2tqw/rqothuQ+jKPV2OD4dD617LIwBa0SFoKp0zNq9Z+GaTN19i54qc1Fa8cTN0XT2moG
	Wc/zuISSgpDSjkCBztNpU4lwdpTbXsDSduokGINHKx8wJ0JHrE6E4+42SP3bG+Y
X-Received: by 2002:a05:6000:420f:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ee53180e98mr12135219f8f.21.1797783140722;
        Sun, 20 Dec 2026 08:12:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2518623f8f.7.2026.12.20.08.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:12:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:12:18 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: memcg: kmem pages freed with put_page() don't use the per-cpu
 stock?
Message-ID: <ayf-YkpDE6ri1vdV@chrisdown.name>
References: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
 <ayaC06NldhdRF9uh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayaC06NldhdRF9uh@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: 7g6swy7jpqwzhcowsqazf4j7oitse9z8
X-Rspam-User:
X-Rspamd-Queue-Id: 2A321C0015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797783141-118048
X-HE-Meta: U2FsdGVkX19AGaSrjESuGv5pDaxvrPJBLk/Y8IURvL49dTQb8v0UYL8WBckZOLrfLmTRT8DJ0OVeR4E7vXpvjPpMXUd1KGNA7CV17L8Ro2oFaAP3sa1gDh7MXAwsqI4y5eduSgvrnJxv7zuOhiDzWF1afaXHxCmKRkLOAxLAPO5qGeK6sn0bifV6usvhfPUNkI/Mzs1/tjs3UlCQPf83rg5IfUI26O18WfacMBJui7a62F8Z4ANzwUZ2XSIyjDWkAik6SCjcpj3HuVGc6WGoTC58aE7XQGHP4myrkHnDiM4vZ/Y0YPpVswUPMKqI8hG9FhI34YsR04vr5WA8A4J4OS9DuOCTTjDsTF8o3aVQfGIvUACT+BHoUtB+Ni7ZlOF4QbDlCK1U0v8rYP9SZHS4mmdkgQNmZGqMD2Tv2VhFidWK69lXofIaTs4O5GKiwrAR6RfUDNpNkq8ebzALTjCfOdDD9xWOEkFcsIZKLfTuXHBhKIt4S6jtSmavH1FMPAL2+XUTJrVGvzoLzCfqVpzArnGXPQgE9jDF79s1drdFyClpX+J1Rg311P+qXuGxickWxRyrMrIBV52MhTGQKB1rIm56diPkvZpdCC1TBv8EeFmbT+76D6ze1gRrNNcbEjNIghmTEWhxB1GYaWdW8fRQj57uQtZJWCindNrwIjm7Nb9Yw0p5dK+k+eZTGx4nr54NiSG/FU2XZAP3j1skynGqyRAk64J0AQRo8ud4Q/VUVw1QaeiTyXl8j8XPsuaIyvpjlcgprLtaSKqAeXgYcWZ9YKWbfau+VxyDLPAPBoZDTJJSNKwc4yrM/fNAOjT+q19WfGkYHr0ZL91J58/FFLjP65S/MX95n42+3HfP8SvEYCuUCGwF2nfBdrGNXinNFwPmPo7QlT4fukcja0uuh5/hzDQUaMfiQuUU7WN4W41a1NZx7hsTJYexJ6cUmMLHW0qvRM1xP1gcirbBmyMtapF
 h4sdgp9Q
 ESE2Z/enh1H28AZsE55vpr+16RghaVlxpkQW6xfMH6QxQnLmBTNLowfWGmV9uOVikn2xXw+udoRbPQVKSZKKozubq/XeX4644lYMrK79RoACZiQVQGoDfn+qXf0J16Iw0bNJZ6Wg0vZhTcqB0W/6KIRdHm3+UYcRrtaDaqEyRdxoN+eASeqLiuN69gGtVn1bxW+Xj4otliKr09f5Xj9Wm0qlWiydIlKiy0dEOXBjkgtxr2PRQXQtGlFpP1X8iYJCycXyH3Qv7M0L9PdImdxS79t4CP0zcpw/TYKfS+NOCG0/iC35OFilyVw9xd+zhEuO3qbvgB9SfEFJ5AesSzSf0oV2C68gO9L7AtnMykb3WB3KLjoNk/ckRNWKlEpZ5rYbQxqs5jEUDfMI1kf/dYIahylmS+9OKJ45LdktVv7YC3IeBWNa1ZcFyzSvBZ4W2GAp2boxSdH6DcL3sLWaXZckiPs78T3EqdsXfFuQ4pk/n/mjQ/tKdz8OoU8mY/DOLcOR3us4Jyits6HKWA8JROAMUWWyCvq695MrLWd9Vua4A/P0QPDXeboi9CZob2s/7tbX6qxMI804Cgh/H+Vr+zCdQzmz3pUAI7vL9W0hrAIkm/gUSEcj/vvyFYjvichRqmCbxxiXrbSdxLnj8rnUWMx/9Uw1MxNXXNs351WvyL4krqdWcqvEh/3wEusohZm7QzyLX3dtLqfDfe9+j1vaU5ozirwjaCIzav7cA37/gVZszxQOay/M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian, Harry,

Harry Yoo writes:
>[+Cc Chris]
>
>I believe Chris Down is working on to improve this :-)

Thanks for the Cc, Harry.

So for some context patch 2 in the patchset I posted makes uncharge_folio()
hand kmem folios to __memcg_kmem_uncharge_page(). Or that is, pipe pages go
through the stock like other kmem pages. Patches 3 and 4 then let the objcg
stock keep whole pages and then the next allocation on that CPU can reuse a
freed page's charge.

>> - Any reason why uncharging a single kmem page in
>>   __mem_cgroup_uncharge() goes directly to the page counters and not
>>   through the stock like obj_cgroup_uncharge_pages() does?

Not a good one as far as I can tell :-)

That came in with 5e8d35f849b1 ("mm: memcontrol: teach uncharge_list to
deal with kmem pages") when no kmem uncharge used the stock, and
3de7d4f25a74 ("mm: memcg/slab: optimize objcg stock draining") later only
converted the page allocator's side, so it's probably unintentional.

>> - If that should change is that something for memcg or should callers
>>   that free a single accounted page at a time stop using put_page() for
>>   it?

memcg, I think. After tee() or a splice() to a socket it can be another
pipe or the network stack that frees the page, so the pipe can't fix it
alone.

I ran your pipe pair program (now that's a tongue twister) with one pair in
a cgroup three levels down and counted calls to page_counter_uncharge() per
million write()s:

                                    mainline  with my series
    writer and reader unpinned        320209            3648
    writer and reader on one CPU      883026               6

So hopefully the series I posted should help a lot.

Thanks!

Chris

