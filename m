Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D64E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTk//Ggk
Received: by kanga.kvack.org (Postfix)
	id D8C4B6B05C2; Mon, 14 Dec 2026 13:26:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D64406B05C3; Mon, 14 Dec 2026 13:26:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7A366B05C4; Mon, 14 Dec 2026 13:26:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A90126B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:26:30 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E22A18038F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:29 +0000 (UTC)
X-FDA: 85543418898.16.762543E
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	by imf08.hostedemail.com (Postfix) with ESMTP id 14DBD160018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FTk//Ggk";
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272788;
	b=6yfaLDJlzyWyQ97AOPx5t2wy3nJx3sOg+Thie4nX702YV2vv5UVvw3siqKkK7Fg3A2fT0F
	jmOUSfOP20e3KXuTNHkOSQC5w+9xS8Ia30oQ305Jli+ztfTTYE9y8HrWuIGlVY53DRH8EN
	oWuxPkCkFojkiuzrH2D+J3RQYwseXoo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
	b=E2Ab/y+fif4vPHnHi1n/2EFDHidk2VWfjze7BDE3aOKEbcj1bMTgo0QxK8owhXHWcTcjRX
	h/W8yhD1SKtFNkKql7csXMEJvJf2ppioarGbiBqHRgQaWqfHfwMvkLQkL6LEMnKY9b16+N
	zm58HLz+Dnk/4pOin6h0heFy5EOeRzs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FTk//Ggk";
	spf=pass (imf08.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so13022945ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272787; x=1797877587; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
        b=FTk//GgkDuxB7QpzAPWASGr8Bp+916JxUZWUZJhkDZKELH2VCEGNYyiY0mokykBCSe
         xp+HXlan7XCGPAHvir6eodcOAxw5KlDvHwN33Mwi3LU/IM5FUQw+7OVwrzzKsfNojKlk
         1+PgtlY7n78PBW1YFV0278dWOSeLKyxblzpiBaaO4mD9uu7RU+NDXnySRvJgjr5f06YS
         vIB7YepKF/uQszEk4meup0pFEZgyvXrUEeZI/WTJZkxiGh5qwBhCwIEWhXQFx8bI/nnY
         ttJOtkeOr8Ckj0P/Rye//CAePXe1e/QAUrkSmq5vvrhLE1cNjZVUk14KoInC2cwvHyw6
         SX4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272787; x=1797877587;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
        b=vZk6LkoQ5tsos4evGP/Hi6RzWOXrAW8XFJwkQATvt4QsKZQqRo2tiU7AHiuEe7mc69
         4ZiA2itsuK273j70w6yYB0usQWHObJ+WjxYNMPBzIdO8VvgcwXldnrPRHs3dN984MoL2
         1SgHmBtAlc++WNojCVTEVGnzZ0YGKPPjcOPt7cUkR9QJfn7pGJtMQhX13vL1vCoEIVsz
         8tQ3Js5xrk4kj3MbDe7QZFj9ht53JkKi9hqC7wMuTL8s/Fb3aXdxtE90M5dEMRIXBgJ/
         WDACBDMCKZWcIovN7yIOOgGOYrxI0ecOzQW2iUWyjrlqO1osnKVMOAyT9tUdo9LKV+3C
         jbZw==
X-Forwarded-Encrypted: i=1; AL+hErHM/hHuu0GTSR/kzeXwg9cXe76ob6f8rPEVXFiUDbugc4lkf0W5Lx6g9LFG1+xRxYu7yzPfJv/rQQ==@kvack.org
X-Gm-Message-State: APuU4Z/yWtkfUDu8qCA6zG5714MaKgz078TuJlVkQt3wPiTTP1quOAQA
	GWQm7xVtL8pVxXtylWlRZzUQyRokug0xMldx9d+pgBZPT2cY08fOW7Ys
X-Gm-Gg: AZFdTZf23JSEpDoMDcCbHm8o01kYaM8GnV2l2RmF3S3inPf8I0Z/W1TsAjkMr6oJk1o
	Ebq8Xmln0LjM2kIw910Aedrdt9+WbIbbkxEVoITlAFMn6HQl+1pA88Ahu8mwnH33yxkhqJ6anis
	ZzeH93lKB+20BSB4gGQ3IUgZj8nb/LCmOeTWkyKmiJb+uDB8O5ciH5SVG3CiowqXAD5Z4Vhbbyf
	Wtq1mm67MjoFat6IEhIh1wRdqp6/TzifJYogTowFFul/gD2HB5msuz7Qie01HugphRaZPKwuhZN
	n4Lxc/+TU+wzDgK02KCgV1A9IEvT/YeDEvhFtWUx9AEqD9MGiWvV7qsdWYboBo3Yvpb5G2+W70W
	+QzSnKAC0LZc4Sy4mWS/+Omkf+AApabvw52JzYGyycKNcWCoy6Swui/ShLwiC+jSz65k9M+Mus4
	DJKwc6xNFmGv10xom1YqCh65n/3uK8jnZP7YMPtyb9FqVjVLQukLxJZkdfyO8f90yK2FHRPr2J/
	aFVQuhUZLWPR8PJz4i4fKgYJhpcenqRQcFz+G/ZVvKvqzunV08/HvRKYPVGAzEUY2/pzLZNUpOc
	EGpqHJuQPDwMQYBe/nN0qxmtuy2Au9+feITlMU7uTIe9YY5aV8yj/L2pWm6nbkYUK7u5SGmdNp1
	svJ4wjBPDJoNcw/L5BDYI3VJSqKvTCnTvy8eN5h+gbEHIqJRxdEp5WzU2BgDCag==
X-Received: by 2002:a05:6a21:328c:b0:3de:5212:ef4f with SMTP id adf61e73a8af0-4234121d488mr6635317637.28.1797272786696;
        Mon, 14 Dec 2026 10:26:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/5] mm/damon/core: fix 32-bit overflow in
 probe_hits weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156819.85.4106539024755686556.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-6-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-6-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 14DBD160018
X-Stat-Signature: wmgkbc7smfzd393i75c43phci5sa64nc
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272787-510153
X-HE-Meta: U2FsdGVkX19zW1FF2cBCAvqhDx0oDEe3SwtHgKlUgUsbi/muFKkD4OT6aNTEodyucXGbXeVQE4v+96JF36j7frSywN8RfWuK8uiuUn2/OLRwb6Ref5YubNsrtXl5uSsx95McM8IfWtgM2dNkhvOPsohnOLKC0Q4RI1oj/fM2h9EZz3KO28CD2o+YBvqesCqJ/dgl/SRQX9FD6C9xArk/I0gafSMyR2Ai3jHk4ZhqLJOm9Y6vkZOLBMuM7jghDfeuPAd/sXlGMHVC0xk2ASpQIzbCA1yI1pS5CNnrk9PJ1GShxpuSQWAxgEWPh3oULh1ve8OAF9c3n4BGahRpNhCX1Pqbg3BwGw6taTOIG52kv12PDap87o6DVNH2FbHTqzD9SFGdA1FduATFe45qB+wFsxyzXocOt+FT53titVakb2+Fm4QEVF38SOyHI7u6yasbNY4uMsCQBI64ZiI0D7yrNqra9YknH/BuedI2BLm7AXQkoOb2yS0oXG6zdjm9WmfSkVoQISvEFgWVr+9j2oMxjlb/eTkBIx4dFaGLxqzkNI3pV/senezHRBxqNEl89XCE2pxA1tT5y2lAhbnspDdFRMRpHFjQPt5apZaDTBu5il4+mI2algvG+WFtn9OzPUDyk+NAA5f6ZLdIVQKp3Y8OyY+Www80krwFAAGRWswLLQyr85EFVBB/jP0PiMZQk6eqgNjv2BRhe0V8fKGaSVhyxFRuVxV00mKBY00115GZ+/Vp9h1aKBsxUTAwry5LkNQvtIU8Gh4+O8kMZsaLlrCnyMGZj6LNdiPji/orsCzywIP2LWfbxwhCOaqK5ePElblFbr9DYSBGiulwc0CV9Pg4k9lPZbnM9qMs5jEeXb4DXS69pYQ6NweHCYie4VjA/M4MyhtqRWz4lRhMkO+lzOzSZite3kFbs/We0mzm05t8h3rhPEYrG4Ma4KRd0DKnTB/j/+fFyi13nst/AlbW4+Z
 n08YDvdI
 XRS7kh2axfslDVyquDv91jtmpn7S7hqxrdbAk/e3ld7T1LK5sRofIpmXlfqRzdu0CyOJvI0iG6YuWntlMa48uURuZ/vXApgr+uIM4JRyVDWQ7YwNWik3hZaydvG8LMUuMsIu7RXXjaroiqivh+/Ji/HF3uWZR0/nhpFokd1niX6SDcQ2RXNaXktW61jjrHSJ30XJ56JKvttpMa21EJST8Zc+7cXj38MblOcFxPM3gzY5Ebgidy6IIOxBPM4VNTw1lZslgTVX4syjZ7rl00Nj6cSEAVYS5At80K6ikbNkemTrjNSdz3Gz6Qln0CrPBi2eBbKZNCsMB45N0SCc5YY6JTnuvkqfbjE638HBHzqfcJrQpFwCxe6TLhR4gWepVQPRsR6fkTn0AGaJz0nKllYLjavzlwP6dqIDJp1D3J4zSUT+xwE5vIJJeH72QW+XBFCnx6+uC+wxhf8oWmPpEc2TP30lP/CMmbaCLNdvP0oi6diGG/r/GLkhlrORjQOJ+1YV1SYDnTmcXoRgH7Cj9zLa6leXwIOn9G25+yu2j0ScarSxqnVnMxOTyonDw8KeEAqgsqFqjzuujCBrd3v0pXXGAUsP3GZvgz9+2BntLDD15weOqyCQDYu/A4ArB3GSooXZB1g9CmzTcpgXYRtCqcVl8KmMNm+AsP9wE2NVcNSokCWV2EbI+LTwRP8qStXLTa3q6muyB2F3WYY8ONcvAU/uegEHUAhTiXKN3pu8S7fbWnV2mbEZ9BrygzMbd14dW4aX3uf4REW/jSLZUQrh8KIMN6bYUVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:43 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

