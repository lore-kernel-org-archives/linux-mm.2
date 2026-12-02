Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EABA606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyJyj9os
Received: by kanga.kvack.org (Postfix)
	id 8A38A6B05D2; Wed,  2 Dec 2026 12:39:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87B066B05E5; Wed,  2 Dec 2026 12:39:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 790BB6B05E6; Wed,  2 Dec 2026 12:39:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 557C66B05D2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:39:37 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 25165140407
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:39:36 +0000 (UTC)
X-FDA: 85499755152.28.ACB80E0
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3EF19120008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:39:34 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JyJyj9os;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.229.7 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796233174;
	b=UKgE6bXGidMZrlAcdY3xZWfd1N7X5T1Ut+Uz2lZv3UncnPZxxzt4KgjCvlvBYsQ4Yc8kU5
	94S9yc6CHzEcOXCYGUouLK9gpn8be/zhf15PlF0XMqFnODGR+zyI72PUyIAdsvzve2rnQm
	MyIsPiIJEUkPfHMGomt8lJDirWWqEWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zi0vf9EIbU2KbVdyFDJHXGj0gb5kgW3LjvRDdcT1qFc=;
	b=kcPDUsBBeyt4sGUSuXyGBKafS6BL5DmXEfOEomipz9cmjAVc4fmJ+lEzzx2MpeV2pXJTHy
	T5n9rmKrsZQBl5Tc+XIp2PlcdJD2+3uEQrGgDwd2BJz6J7UhCHU1DMyzgZdGUmJlPdKjy7
	wh+i+b12cgDA+J3J2JMgQsXTiN4WSTk=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JyJyj9os;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.229.7 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso2065399eec.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233173; x=1796837973; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zi0vf9EIbU2KbVdyFDJHXGj0gb5kgW3LjvRDdcT1qFc=;
        b=JyJyj9osT9HLnYu/qPsreHrC9G8au06fQnr8ImCSbOP1cotGWxV7rFGk47ODywySjZ
         LIu3Zo4DpMMhXrCTJGrhSZYerZyLKd6XGynT4KXl6PRRjXyV13jNawMnib0wGE1bJ1ur
         MwLE2jl0/Ozr3UAyImYbKROkgUqjewEPN2CazA/OXKybmttTIaPAlSLaZ63cYkW7+QBf
         IX/3IuwkoMTOpyM1bMqnmoMbom/iYVKO/vCxEnSZ80saSZOnP4x0iRbtODJ/nc6r3IKH
         jHaCPf1Msb/ysCk0mCpOlOJ3WasUauJlqGzyKoPLE++q7dYCeBLULiP+pLHE7BBKyRWO
         2xYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233173; x=1796837973;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zi0vf9EIbU2KbVdyFDJHXGj0gb5kgW3LjvRDdcT1qFc=;
        b=xhz3LVcMocA5Ae94Ay+bvzFu6Nf9Vd49wEhYIS1PEIU1w3W6fgTlnRUviCFIj6I1qp
         7cRe3+gZ0hd9rXj4478lJsTzQH6q16YhDy905bcuFBz7UhAbdblg8WHM4O8D1GHD4+AR
         t1Xb1AkLxVBqDEOhhaBOkLwY3WBkMhJf+BZ2Ehnziy3ISKTCZrhoRtH+ecRO24fpNgQ+
         gjRXpHMANvcTuAmggJ3vl98v7ab1QnT/eUgKAnMcJI8wLcOsZFUK+inKVHseeO8HW93D
         RM+y1H61CI9z3hajizzouSvhbErp6i4imv2XNXdh+pMCU7VrV28IqB3ovJU5mY88z01n
         HgtQ==
X-Forwarded-Encrypted: i=1; AL+hErH+gRhPFHpe6mdA9e3/pHxTO1KN/3sH1GqugwA4aWwsjfbNnu+vZRNtvH3fFDiLwhlpxEJO2Rl+Sg==@kvack.org
X-Gm-Message-State: APuU4Z+qdCL2sJ0Dp6xoyhVbqmeWkF40sLnn2gzXy9o26knHAYSjkzhf
	TWCvzQSv9XHNPRwkZ76vJfXrAzB2dA3GWxVspbCcC/4fO1291WTHeY68
X-Gm-Gg: AZFdTZfq4cQ+r1LZQHGJvKv1tpi70TBSgSpu51EyA9sJlaxROyokUilr1Q0dDIJ+oYY
	a1CwvhfFCfM5tLh8BxITJfa/9sak5E74SkA/mvrFFzCL2v3BNo8oVpSl+BErRuaS/jaBUVfEcHk
	mCJgTJ8T+Mk+AHJXcKnpZIxCfY11lUufzF7+NVIu0shQywnhS0MtLXGPfkJuz0eL65zqULUyWkE
	gAfErdA6UkujTmGPJ13HEmWuHSDNBtS9Hqqho32GtQyZ+qQG7haFOW72e/AFt9PKTd9JHL2EDh6
	zmAVs+nUGW9ep3A5wJNdEe3QzwJYdFE4jjBFoiJQUrAnlu5oDVDqeHoLRN/2teyanrbuQjrUXOR
	qrkfoTIpqTNILYRakSSjolkOXptaHS76iCBYWwWMRzA1ab7CDThyyzW7rA9okNSfg2x0aEzj4Bg
	K1cVlFxqXBsurS8Yodk4geFv1Wbj1u4nNXPGI2cBZ290S98N8LMzPFqoayyvWpzsNTn+H2bfar1
	iGdY73Q2ajjaru/aMu1Ya5wgSgmW3grqjB46G5TUhI0EfcLdZTE40E+tCqs2rC2iy4FgtsSOwTH
	8pTNcFN8GySWfEQUJY7G/ERvMuKNz+eRKqfQSBwfSgiYyUnf4X0PEC+WLeT+kLZEJF88fCmLqWK
	KOf5y1jDPr9LSJ4lmxO8ZgzY0tNFImYANUaliI1ZUmTA7lb3na7DGlBg46yzIEPNlKjAZo1a+Y4
	CND9LZEbqh
X-Received: by 2002:a05:693c:87d5:20b0:36d:9900:bb92 with SMTP id 5a478bee46e88-386a0ab6830mr32889554eec.10.1796233172810;
        Wed, 02 Dec 2026 09:39:32 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm120394285eec.23.2026.12.02.09.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:39:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits
 weighted sum in damon_hot_score()
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 03 Dec 2026 04:33:11 +1100
Message-Id: <179623279152.18.12629425945716322074.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org
In-Reply-To: <20261202022833.93546-3-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
 <20261202022833.93546-3-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 3EF19120008
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: bd9w7y5szg6jgrjzyyfyd7ycmd3fn41f
X-HE-Tag: 1796233174-519457
X-HE-Meta: U2FsdGVkX1+TrS5Qo1Cdw4qfgz7XuqtIznpWIBW74brhAPZfiMh75cGFfYCx+0bC/MFxKE1kgX4w6ekPcDyfrFZTp2R/dtvPn7K976NN7OgLQPC57Z/Sy6jGJx5PAdbJsIAXdshWuwT9yuQe9GPkbXiKoxOfpgokBObHfcPrVBHCcsuNhO1C0MJdvZTEK9e5oFEoK7goCS4/Z0UXTbx2j8hybGzZf3PAiU3nZaNE7wo1UDe1WRP7dOdt+gah3hsId7PawpbvemYNxKbdqiuQN0nP0MGoE9ylwvan8qzFXMYQ00vcK2MveqjbUlqCVRNK5drFRQ3bLyHpXFQEX/ADStrJF610zEVtueg3aI7r/D7yfqXG9OY/gjG/MVW6dzdiGv184Lvr6n2C44iKJWSOVG2fzgB6OJFKN29GJPmb5J238067o9kHhR/nG5VH7PN0PBowCK/DNfTq2T77xtck2EDA/UKbvwQjakY/MQvQLZCglcAfNvSr+0hAlM+vxABBNEA1fu2iv73ZM2asajjdO8WZgUEiqN5N027x0F4H67au6zjJC63QE0xDIivtf84odsTE7ZNIB3lFbIC7xEj35Xonglo+hix9ycwE7aPCNNSDqdiFI6UwRujWv1UV37jl6M4FC82SmgfuLkt6kMPdFjda+lWVCPCNDrXG6OfLHO0aI7MoCJF69lw+dolrWR0aKEuo9WOZ6TSYgERYPWhUOruEZVdWvHlv9L0uJPs/tq9XKyR/ZONfAUlTDjvT/lazu0WlLdCVg6LTHGKIlo381WVD2U5eONuRsjGDuXmtuUJjJsRGdbxqSIq4oejWVA2TGmCp2lD/TW31rD0MycDGFdX0PQQ1Df/Oo6SnKJEj/S0c1P9g1KIeHutw1vAJ2rfN+gaynLB7Xdn/sp2ww0eDy/LqGQedFUqnyOGjFOjnmY9+QpronbZXNHaAYAgTBYL39To8lGmHMUDSEcJfrpI
 hdl08i2U
 8egbIXIPLKOr21z+E1AbRZa3ehtWcjXsPJ8B0d0Tmq2B9LF0DBupWry3cJK0jgZCeUtBgwZr+/gznfmrEF/Oce+A8XZwGAKCrUhVQy2u5L6R04vG02wOHirp19WoEz1CIyI0rJafcneNqrtjnwYx8PFZTn/W98pJ0J+RX1tWvlK53vm/62XOkOlnLHd2juE2Jh5fSKuSBolDXzQO50xitGc7508+2/1WWHGgzSQ1/R+plIDt9wCPLj3JrMrr/5C9AaBqUhmwluZbLKQl/np+olmtYwd1ZemeWKylEWPTgozviPVtEFr5+6xJKIaWArYJ3yclLbvOMb+iZK1dkuOKUEsOzBKrrMRrhXWEOcRDLAiJCH9MOvBMUPsS20sTQsLCTEWXE+2t/AToscxyAc6gQuVosi5KOJCh1c97an8rLKsd4AmT5oEIs92tUJePKpuPRrokFi91aVnZwXb+qkEgtk3ajfjMVtRPiEMIMkjsw8eiEzPvYG7TlyWOz3gWanIhBzOOvZlzD6R7QWIWKPfQiy2oTQLkxNwxwZfNSebUcdMaPcsKAOZkG7E3A/yOcfQsUDquVD7i/GbVDSGN7WRwP3ClG+CweX1X8GdrzBhDK1N3ucN4yZfRqWlIPdBw9jVB92Z4RgsOGIH7z41z0Ftw4mwsiRxC+JOZ9X+kp2jkx7ZAEuw7AcIYYSi5fXuosa1zA8FB7V0dRSSC/hHmJDrBuM5l9xgZdveD/sFvU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Tue, 01 Dec 2026 18:28:31 -0800 SJ Park wrote:

> +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);

The remainder times 100 in mult_frac() is still computed in 32 bits,
so it can overflow. Otherwise, looks good to me :)

Feel free to add my tag once that's fixed.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

