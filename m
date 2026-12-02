Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B23B606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 23:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CEAzKMxq
Received: by kanga.kvack.org (Postfix)
	id AFBEF6B05B1; Wed,  2 Dec 2026 18:16:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAC2D6B05B2; Wed,  2 Dec 2026 18:16:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BF646B05B3; Wed,  2 Dec 2026 18:16:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1B9A46B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:16:44 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 98630A0550
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:16:43 +0000 (UTC)
X-FDA: 85500604686.27.A311C4F
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf07.hostedemail.com (Postfix) with ESMTP id BD37240010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:16:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=CEAzKMxq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796253401;
	b=eWeAp/N/RjsoZQi7kl2H2b+/vsiWlialSDW4tL5S/40Pk4VGrW7SmGDITKns1dxyxLAG5i
	fUZZDJUXBt66xM88p6P/wnz1hrJa2hO6lcxfA6bsXNPC0V8GcFNZ5Xvp53IlOXWe+C47oR
	Si1kDlz+WL07RVx4PHlMbaVJC82Q8E8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796253401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XPVz7KCEDONbj+FBmeQg0AX+u3XkinvsKFxeGMlAHqs=;
	b=Dhm+RhY2q8crlrEHIkbRuWkqwlx2VfZK8c4k95AF4jepIibgR5ppMZ1pnzGI+i8FmYnCOP
	oy9d5KBHTTqaz0ZpFLN//EDZ3nmmaC3ShxQkMwZjTu45lNamLjxiFa6AhyxS1CukCmxlPV
	7jUHgERrvFno4c5fO0WDaIJPlZJF5/0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=CEAzKMxq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b51871c5c4so2938147b3.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 15:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796253401; x=1796858201; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XPVz7KCEDONbj+FBmeQg0AX+u3XkinvsKFxeGMlAHqs=;
        b=CEAzKMxq6x+n9VDYE/7BxyHJJWP24IaFAzfc3IwHaG/4eFnOyAa2Y4vE5+dl6GcT5C
         eek5S4N9WrSJAP5PszRFAmBLlBjcjTNDW3eSaaQcxhbOAZ9KabvmJsO5GREsqVbkQXsr
         8G4ZqbhLo2mA93wgx7s6vh66qlAZygh7V3wBg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253401; x=1796858201;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPVz7KCEDONbj+FBmeQg0AX+u3XkinvsKFxeGMlAHqs=;
        b=mF9mqS5aLSKBb4+QJ41IFOQeXiAUUFc1d21aaOI2JNq5eKgcmzGiWvaSdlX+yGqbBw
         DsgtQsHllBQzQltE0fiJGQw7IJr2Ehqyo9hfBmp1abUyuoZGaiCd6ZnqTEebbGqsqmlH
         6wocOUVX4A2u/7Se4w3asrJBH9W2RpDR9yrRi5RMJczCZebeTy92AUzQjgyyT3ooNiFr
         KH4U/rArhQI6meoFpbAmmz2l8ezbtWsZxjnehsaJ6Af+kE4DGltFHCVhHCJDacs8dePE
         D7pYmhXLWO813aVYbHRDBlSGCgvgR3bd6KYFqRo3QZRYyZgRz8HeoebFRzzK/E8f2/zE
         AlVg==
X-Forwarded-Encrypted: i=1; AL+hErEbwBuN2W/x6NcZYGw8JQGz0/7dVKTkEOqw7U/1cG+9LcLqebDXeyNm9tcM9Pft/YzHGtrR3diLhg==@kvack.org
X-Gm-Message-State: APuU4Z851cUljDvLIX5+xp2dW6BDrus/Rz4VG9dXBNAm0RG0/lW/rglB
	wiLR9ji/jK6/i9Je6t1r+xL5nphZD+epyMCJYtX+PMBQrYz6bDZCYa3RMaFTvtt97yknAGtHL7U
	dK6MYLap+XlKhrfTF5Q==
X-Gm-Gg: AZFdTZfQoqA4Su8Stg1kUAUA+ksvxGF7wCLcto7uOofsTMRBSD5RfzFoH8hiyp1PcA5
	+8nthb++LMNzYBiMPYKcVX3FCRN6i+yOLrWOg7gWFyokBWoJzR6vIIxSQ0WBd68K1oFSJJsv+In
	WjPBpZQCNcCISvLghab4AYzh04SIBtoGqD4yJckWxz0SmazU4taJHskm5UfkVuZmy1UGnj+JOAG
	VzhIxqK9UAxH71oBTkt7JW78VaN9oqYA2XkDbjElmWnXVtgOZRcXwaxMdQhgaTPOXTM8Cmv9wuX
	n5ipRqae6KREk9uQTWXxBagyo117Qwr4RFssOQbDlE9n3Yz46elMgM/Gll5ZpRn6hDbspYWbEqJ
	VLdcMg9s3QqvNz8VHswlv8y8EqI1SXhIo4bRxIgD9isVCOyYVQtitp/ITRzWe5O7KYe+Do/ib+O
	xuMYPgNdszQ5d4513w1EdBg6d1mZHdQ98vqgLK9cHv+EjIoFufERTIHGBZD5BaTYGeGKKGlULv4
	2pSrESKJhkayOHsoQQA6scEA37TG/A/DKUVklaUd2aQZ0PewsDaNTZr+sTluMKcIoeJiHXTi6/Q
	k4wEspQZRSf1xVD3PfEsyIDLrTUJQf+O7QoGfh6h5gMuLD5YmW0ed8Gh+LyfBtDS11RYmM682EF
	sr1fvH3t0RO+DrtHdn59utFrUvajc9AWGe9OEd7LTtXJJStt8qplSFOogoEmXtURa01xxRGVzL9
	Di/1i101mTW8eTZvHDbcCiNipT5t2Hcr0Xkka63HgRJqYxCplxnQxhuUIH8RqE0fhOiNPBJh+/k
	HGxHE5yOBgSAS2BfompSg4=
X-Received: by 2002:a05:690c:530a:10b0:8b5:6339:20ce with SMTP id 00721157ae682-8b5f5a7aaa9mr1602997b3.12.1796253400868;
        Wed, 02 Dec 2026 15:16:40 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b59a06f3e9sm71768807b3.25.2026.12.02.15.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:16:39 -0800 (PST)
Date: Wed, 02 Dec 2026 15:16:37 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Chris Mason <mason@kernel.org>,
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
Subject: Re: [PATCH 2/2] mm/userfaultfd: drop fork context reference outside
	event_wqh.lock
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org>
References: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
	<20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org>
Message-ID: <axCm1YqglJLIJp2r@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: c615okjyipyurkm47yph3hzrwk3996zb
X-Rspamd-Queue-Id: BD37240010
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796253401-610837
X-HE-Meta: U2FsdGVkX1+6JdQitgmbUwRF+j+twD84yuKkNBSFEXtYf9A8weqEudnTcSsphOv3TAfqbIjNYfp10v5JwmOI8JxDUz7gKM9c5O/FeM45S2UNM+Yn8l8gJg7mmIxGy2fZ00oJgAWeA+g3eNZXuKzy8B9Rua4nAn67M6NouOyxqInWVyi6RUNMZtlxEM5o12vwDHanb2E2F+4k/yu8+YYkIA7L0beYgrqhXIMydp1YcCnWmfJT+YwmmgCGAsFtYDBF5JdZ7NnwzPMbUXnPwoFkNKV9/nQNnmb92+ZxUwCl4l8DIaCF+FRMYYJ2jtOWP6On4PQkVImGpviGVHnO9Tt4jKhdGvupyWcI9KuaS6jigOHMl0cvAjTdFHMI4FQvmThNT8VfPQWYSYq9XwvWcC2DMQ84PMUAH9AK0zvu1AfIK6yg7JwhFoXZ+n6H6d1bQ+jse73wgZZNODGdZqO9amNo84wpza0Ry5hZrsRdWqLNf68s4K4k9cBdML9eW5ICHQvoSUVFI4ZwG5EdZKGonh/NM3ws4lbbm4PBitxOwpWW4/lcFhSMvpO0jP8c6YrFjlPP0wIQs4raaI3ccjFTNkNB1P41JewsT6hQCiFRUBhgAXH/64/9aVlGF1jhohBiSVZzT2aKc0Izv9QaUrcxN1Es4Um6IoQqlAxAs08yYkv4AlWAVQPeyvjew3q7gH5/gkDjr/iHprCS4xnxtmBnVqN5N1r+Rbmgv9KxPVnnEt3utVQscekjnATlVCzcGHfwGIGvAJb1v/9Gybx6WSVR9OYJBYMXRWZqd6d+WyhkrluYAK3MWnmP/Kc3hDaXgMtB5jXYnlRrPgBoCLe44+5DUXS4/gYB9PGSRsVA7FMLS7fGpko3KTVOiqG+ND3eDc0w0/xaHW7nbWJ+cNLrmnk7yQ9/xqazadn7PqpDnQIJiRvBXMZFc0vfw5UnMOrIzkmpAI2HL5L0LKfH1moEYW43bgu
 ouTM2nOV
 WAfVeplRM96CSQFLl278NHqHEeHrT5YQDJUb6cMqWz+Cm4k7q8wad3A0H6L9qtB3qGgRj+yzaiMiEJkLIH+SCH+GefrlIC56CZb6qzOooVflo45IWeR4eFpIFsamV8+1ijOQjtqSQN2Ijhdfy1MB+OyR1IgbJFBkjdF93lCVAVx0YxJ5Cdu9dc5bhO81Y9GZbxL36z4Hy41EWRkp2rRYbhKdHqzblxr+IRe3tsUsHlhYu6qQgLSrJuv+s5Y1Uw26CxeqLxxw9rVL+OCyh/dFfbAWMiV1bWWavE/sJNn64A+JsFOuoSohnhvkzL6Z8ejmZof5UCHCldzKiF/lvWmpqIaefCkgAIP9U9AwnBTjm1XawpMRZoHaVwAQUeFat9rTNuHUkW5yqpkYrIdMguScazuPngANxWQk5nPNJv7bLdkOweqUwoaYlotOaC6JhqG8tAdGsLJWwkmxnD2nuDt0Rkr+MQbQrq5IcVSFv+4it5r5poQaxooocWqMDaRM1VDizXVnCKpbrgJDoDfJGRJyRHbcGvUkW6Or2JRRkH2Mh+a58yFHr/qEiosNClcJA5UzWjkFI5axBpynSx1035wvSip3yEsAf+tVbWm3w+t9vhoo5zaIRmf79NAJFbe3fri0MeBT9Res1q3DBDGmsM8KzQ2KxtBwPTAUqXX+a3q/zoo4JLbrjHq2VaIKSDiZ3guKibglkBAKaeig0YHnirM1DDLNAVdu/v2XPH/5K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks, I've reproduced this on the old code, with an msleep() added
before resolve_userfault_fork() to widen the window.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

