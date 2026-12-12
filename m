Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEAC7606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9Mv49Od
Received: by kanga.kvack.org (Postfix)
	id 01BC66B05B3; Sat, 12 Dec 2026 11:53:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F08626B05B4; Sat, 12 Dec 2026 11:53:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFE306B05B7; Sat, 12 Dec 2026 11:53:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C80E56B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:53:04 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 434A71C44C3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:53:04 +0000 (UTC)
X-FDA: 85535925888.03.99A6CA9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 96CAB10000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:53:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W9Mv49Od;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797094382;
	b=VEIrA93nwmwUvsxwrGRTO+EQmhHH8ywczzq22tG0lVzjgplqpe9rSABNGQbvYMrINwn/3m
	E4xf0OZglnIY2oOUYtsUT0rfheYkslLA5bsrb3DyEzPKJ1P58lfiY2opS7DO01DBpNQvu7
	wrlhmymHU5xQIcGOhyqe9pfGZMnvFH8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797094382;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eJ4mOAv+tSxOdqFFM+AFDYFktsJrNTUUg0F2WgbtSiY=;
	b=WLp1gmUO13h9Nu5/+tq0nVOZhSckahhpOgUE3zUUg0z3W+gxVpVal+12fY3Iqegfl7ofhB
	p9Hy+X/3f05ts9+gnFV35BZximjl11hOYeP31oA0MTxhgo8K6z3VVRt5UaCoo8S7Cg0pCE
	OsXVcWs0fqnia8PL53XTkuILRGb+GHc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W9Mv49Od;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF86A418F6;
	Sat, 12 Dec 2026 16:53:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA8D1F01562;
	Sat, 12 Dec 2026 16:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094381;
	bh=eJ4mOAv+tSxOdqFFM+AFDYFktsJrNTUUg0F2WgbtSiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9Mv49OdhEwxGoH9kphbgostAjCjsVh+Ueeou14UgSd2QCyBcsKu98otTlnNaI4k3
	 Cgb6zvnh8DQnwNxyVsdWFIy91uh6Mt1XFiNHALegjvgBrD2Ftav09u6m4Vl1ZDzXYS
	 Hhf1anecbrfI2OKws4+wksuf7Vm3G7rpCLgGhXUYjF2P/yIMX4NBPx20m0aeVkQHVT
	 v14U5ojBbVmf7+JKeqQt+zsZMg+p+fZwHU2950/nksVpiotqFs+CJYifYeBYHFIcho
	 JTRe5Wan//1giLJsbToSEm4nW4hhjIQMTXj/sUU5xYiMlAilwihSNj73nU3E37ccJo
	 QjqAPZ+ipbFCQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Enze Li" <lienze@kylinos.cn>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Sat, 12 Dec 2026 08:52:48 -0800
Message-ID: <20261212165249.159009-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-265229@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xxi9xdne6p5m7citm8dge5s8r6iqwuzo
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 96CAB10000A
X-HE-Tag: 1797094382-569179
X-HE-Meta: U2FsdGVkX18XM6DP1puGPSJX6xknosk9KWBViJ4xAgJOLCH/vHJUXKSwAkEgJHZ/PrTAMTx9ScK8Tbepbw1fuuBCOm42/sVsH5zmmnSEcY2r1RXxSdT02pu7Rzx776dyVFjX1gteuHi6O32ZCLbPvg+6hzrLU4Y77DnNGoyMa86oQ8f4WutXG49bBHpjOhdTrkD7rYOZSgZacgdJqyet+u/e6PuC6COcrxE94m3tCd0dHQGFyZnO7XAHp3p/JSEyeIaMGobfxW9knfCnr7EBFcArQlWY/7r/tgY07tuFGZAK1iazgMfnorLLXUX1WGeTEWZuM23D//WghomlJVuCXNq0S93Nw7oRp1BG+ByKwAduP38FSE68eoym/na55+4eu8nt97tQJYvdhPa+9G7i/3ecRiWRC6REmxYhIZZnFsybzMZvypqj0IAxpmpyRPp7Yb7TTqWG4m8bwBAXxln+gtg9Dp6qUA6VmZg+yDsjNZig9/jBQn3ymJyIWz0Xr2d4TsYmpjnqUIwWjep10/JRcGAch0IaCBz3ApYtEGytOdkN2oEM9Pt7HRRiUebbSTdGRDrU7fkrwj9fQ46U0Z7t7T0Hitgb2TpRNOIFr6NomV5kqeJBcswMBEdRTh0kTMQIeTm/BnaOj4Fo2I9s5uFjhrbGi5Jhq7sdR+7AsvCpTmyqFaBvF+PF95W9CNJYHRS448c0EN66I/889417y2/9o2Ge/xt0cPgjSousvM90VCSs6aZGkssVUK7WF8+TECYAyWtNKVzvE8m7qKYAVvwr17+MWGQW1swYOM1+TIEUJIsPCh+7HmGjReBO2OfLc3XTQR15NKQj3B49MTY3gD/JdhBZArS71dsLqGzTeWd+b3PwpxwLDd24aLn7POaqyki6cKPclo5iKJH8/9T84eYd9ia34bRgnw1UGoi6OfNmeRiQ+zu2Ywr1AMwgCzdDJ4nYTxpMD/tPzm5B8Key/RW
 fero0Rd7
 so9/HZndvFIYOqdp5FJFGwEqPBLVY4Tf60j9/7vt6ZnwaPOYlW7I4HlacU3qAmj9gE6xbmypXjManZbDdlR1U7G23L+Fua7v28yso8NpO5W0Yk3Mjkco3fnwajlIwL13uqmhGTjhhh3H6WVilG3kcFWpsU2kaqjSl9zHuqbDRQLLCuwrHIHBJ2vt74MA9xwb2wYRGvObGJv5kaWXg1tI/rpyPZjSJuidhX2HkgPYlqru6cJLixedzUQsuDLvVsODz+xMVKfOtVouHOwLF9U3FFOrlrOReY9HqZPQrdHKPZRv0uQQLsdDDQ76dOCHCgJQaqayS0TEDj4ikSgp8huEhXwYg7Fkv9c9BT86WLdy6kWlWDckXLIBC3J0cc6DWf6Pml3VE0/FcAqCZIM99zO/7a/wXLtMufRE8zlEMpu0v68pfZqItNHo3iV+zdDA2zfGz9M2oQD67SX0VHVoPTVUXLUZ1TgJeHnbV23s4V/tkeLfohA9KGR2xVPjUxIAFDWMSCx1tOgnQpiTLtUSEsg2RmFK7alAA4qNUt0fTLs1zma14WY0p8vdkRLuLvquq6OfMYbjL8zChjCmrmuXrKMgYmn4sO8bTz8xHWsZ8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 08:38:11 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/damon: missing Fixes tag for 32-bit size range fix
> --
> 
> commit 20c3fbba2e697e781a3e0f282d36b1af9db9c193
> Author: Enze Li <lienze@kylinos.cn>
> 
> > selftests/damon/_damon_sysfs: support 32-bit systems for size range
> >
> > The default maximum size of the DAMOS access pattern is 2**64 - 1.
> > DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
> > it with -ERANGE on 32-bit systems and a default Damos() cannot start a
> > kdamond.
> >
> > Set the default to 2**native_bit_width - 1 instead.  This keeps the old
> > behavior on 64-bit systems and lets the tests run on 32-bit systems.
> >
> > Signed-off-by: Enze Li <lienze@kylinos.cn>
> 
> [Severity: Low]
> This fixes a bug where DamosAccessPattern.__init__() defaults self.size
> to [0, 2**64 - 1] on 32-bit systems.  Should this include:
> 
>   Fixes: 306abb63a8ca ("selftests/damon: implement a python module for test-purpose DAMON sysfs controls")

Makes sense to me.  Could we add this, Enze?

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261212083126.596414-1-lienze@kylinos.cn?part=1
> 


Thanks,
SJ

