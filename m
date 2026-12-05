Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C09BD606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 19:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=CEhAu9QX
Received: by kanga.kvack.org (Postfix)
	id A5C936B00EF; Sat,  5 Dec 2026 14:47:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A35426B05B1; Sat,  5 Dec 2026 14:47:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9251C6B05B2; Sat,  5 Dec 2026 14:47:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 603B96B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 14:47:51 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D11431605E6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 19:47:50 +0000 (UTC)
X-FDA: 85510964700.14.A25FD39
Received: from mout.web.de (mout.web.de [212.227.15.4])
	by imf21.hostedemail.com (Postfix) with ESMTP id 9DAB01C0003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 19:47:48 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=web.de header.s=s29768273 header.b=CEhAu9QX;
	spf=pass (imf21.hostedemail.com: domain of Markus.Elfring@web.de designates 212.227.15.4 as permitted sender) smtp.mailfrom=Markus.Elfring@web.de;
	dmarc=pass (policy=quarantine) header.from=web.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796500069;
	b=tbLhDdOxjjA5mqjmepaSNKjeBi9JYi8Psaj1e/FyrPWgqjqMHntbHlvJlRly4+BNVS6uaz
	BqJniLsCcWhkc5RfGVRIdgBtGgLTuu2I46eMYxKm9iCX7cS+Cyg2aU2mTH+E2/j+Y/r6Qq
	4kV/xEELXyNt4Tgq9gZeJDWmGCvjauw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796500069;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b14CnX4w/AMXmBkgWsiEXu1E0w7cEyBqd1RPOAVxIn8=;
	b=usmdfUa5524zjoi04gfxMQgXD2jiswFW0U6FSD23jvug7TAShVuzi/akJLMG4EA5T8+6S6
	tCCTDB4nerrR9Rag5EdwdOnRTVou/0JCEv0egsx30rv8KlBsFG5SceEF6EwIwtvhWaBKpM
	a8X4soV6riG/Cf6LSMnMMxZnpYrvWEs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=web.de header.s=s29768273 header.b=CEhAu9QX;
	spf=pass (imf21.hostedemail.com: domain of Markus.Elfring@web.de designates 212.227.15.4 as permitted sender) smtp.mailfrom=Markus.Elfring@web.de;
	dmarc=pass (policy=quarantine) header.from=web.de
DKIM2-Signature:  i=1; m=1; t=1796500065;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:rx/wwQDZ3cGEC8/F+Yl4J/dRrcYI
   JIHix4770u5pxq6rgoD2Zkn7v9bxgofjZrtcuV88qKDfVEvE+nTvlbpVSTp64cD8PUpczwo/ykS
   bkfF7FGaVfCRul7ZvIc4eMqLrbIjN19WvhazjkiU1csw0Xjlmetex85KlEddJw7kaM+egfZzn0q
   VbbkGAgHjUrGl42pKmXwogFK/6ScXm2LUmbhahPi3CoyVqBJ1NS0YLp5OryWzURh/TS1Scusjoe
   X1eYcKkZRn2tY5MzSGXDsxUXRl3SECNsQVQ+n6J0QvASBx5r9WdbY5HznUOYfH8ZHpDgZSSxFPQ
   UXV0oIOw+DYnkQ==;
Message-Instance:  m=1;
 h=sha256:
   f6qo+vgiMGKbvgjSgYYEV/ZCkifixM2SQUSFiAK3s2U=:
   jxQY2r+Cwk5EjjuZaM7u1h1zR6p2VxSoy2XNQa/Pm3U=,
  sha512:
   KCpkFElNBTgJKdMP9+2iAVE0REb8BuB8WVQjh76ZZ4vblHFYo0kh4Lf2imcq63r2YWDQTm/lfA2s7/vgbpZxlg==:
   UA6hWwBKKQsMYc2smdRmENx3Ztkr0zatFTfzeQdIGJe7wH1vXtOItAYlOwkGmtcRt7e2N37hv3zBkgB2hWz5gQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796500049; x=1797104849; i=markus.elfring@web.de;
	bh=b14CnX4w/AMXmBkgWsiEXu1E0w7cEyBqd1RPOAVxIn8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=CEhAu9QXr2Tf+yj/bp+okeVJS0JnGWSj/RGAIJNdSG9Z7gVh1krJrBpKLvPPSzxX
	 /A6Xy5zJp6fmWPSdYSzjc0YuMeZh6hd+XD01ey32BSn+omMMJTWwIdNsJzv3d9b8F
	 8808OVLVyoxw1OLo+V6iGDuRBtCmBRXpTwbJMc/31Xm44zoIypA7xfs+sEsq1cb+x
	 Miz/Ok7IqBz0c1miRpqYvIEr2O+BUFMHolVueM7FH45ZI0vNH8jQXKD5KkPxpp7Fa
	 od7oWMRiVTkbZwHvtTmM3YIthfQR2Jsk50/J6cxApmjwxfd9QCI5OLe3o1vq43nlu
	 8V2h3klAP1yfJ6EVvg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N2jWK-1yaelx0SlQ-00z14j; Sat, 05
 Dec 2026 20:47:29 +0100
Message-ID: <5885e12b-1e8f-4c3b-a373-f016aafef0d4@web.de>
Date: Sat, 5 Dec 2026 20:47:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: =?UTF-8?Q?Jo=C3=A3o_Guilherme_da_Silva_Freitas_Lima?=
 <joaoanandalima@gmail.com>, linux-mm@kvack.org
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
 Kees Cook <keescook@chromium.org>
References: <20261024104552.394-1-joaoanandalima@gmail.com>
Subject: Re: [PATCH] mm: ppm: add Page-Plugger Under Memory to Page Fault and
 Overcommit elimination
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261024104552.394-1-joaoanandalima@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:xMb9jAH8cqjtHxzTq55TZ3OdleBVGxUefJPy8AcGxUm4iSsKRIs
 REfoyNCrAgJnWLvOyyB65CuWkk47LeWqM/G4SmrM/vv9T4E1WqXJwfXUyeNzl0dEwqHcn5o
 GHZt5MN4vMErDjbGO4uSoJKjDF0PJGLg9FxZuQEYrt4Ua8Ij+UKp7vQGZDSNhCzFzEJ11pD
 ra3GB1vQnGSbtrV7TLo3Q==
UI-OutboundReport: notjunk:1;M01:P0:OaJE0jd0qio=;YxgIhyolq3NKRqs9U2US/5Tr+kD
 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
 IW8=
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9DAB01C0003
X-Rspam-User:
X-Stat-Signature: emfbinbgi1hiqb937ohgoi6dxjftg51w
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796500068-626576
X-HE-Meta: U2FsdGVkX19Bzk1J3CRlTiJID0U6qk66zow92rvRrpT6ZGqjHzhG4uTkbTYkaaFQxL1DnZ54l7SBxf4+1JFbkTpOfENxvaR5RHDPdMj+3GHH5ISj0oMs2Tbc000Cpq0AwW26DbddGZWECeL3bbZpBopc0B3ou13MCM9U0KXZTJd4ly+4n9vPDqMnKxnYls/kmgrLIJkISFgfEqDANM1gMd3ApmiwmrYm8XBzyL9o187HZTLB7FhDZgvAy+A3QKusRC/mq1MvpBwndJsDVaUHC1n6N5ZsPUXWFbd24H3hUSo6/evsaCyAXsRqBRphkOBuBwrxvz4kBv4WB/W/ZoRhYqCS2s4sa4CXGZWBYAPThF6LkBlWRGi0BgOnwhXhNm2XdMXZdXznptUoOOyoTVjxeNN2eNdIN/K3dUHlFrQLcJFctkCuixvhqEY1sNC6AXpliPh8s8ZomDUkrSQ1J5tHU5gA19NnnxIQPLmX1p7OGiVzrRGYpwK1M6sPbXHCh8xVRo9dJhoWXp1llZlIm8D2c4a/b4ucubj/tLGRUR2YVKELrb8pF48NGMoZ/hu+9+cbrIFTRFXUXOQitDG30aiIj8E3NSzj/OU7z9+o0Tc+/oLqKotbKO4xG8HghBDpqFHRIDr1qt9PDFGRhcJxA6lu9qkNYvRmEOvXh56/1iMsX+GSPlMWDaWW4vZ8Y2IAVbrsy0noRu4Vm5GNET7LhVIebRNAzqKYnq8N0xO7RYh0AO9/q3l7aaL1pY3BGtOy5JBM1fgKDWOJUcOfRc93hKgmLvU6BIAMdogin6jI3/lb9JpyKG2v2/brfD9Xlz18JneaRHXo/BA6/yjpZGPHvBxlZ+dklcAyrktwRLadlXrISU80XyIsHEUnpnfyn8vyKrJYHarRkpldiCphfEReuvpsuWXYoudemeCemyt2we2UdBlNhu4CeQRUYFb8chgYehr75Yel5k0Fzwj3ijW4wIv
 0LIHag8V
 7Ltp7dC1CzBGv+tgI9UT8Rkjag91tJokN+Z3Upv56WAvWQ/3jTEhkY39rY2tKEpbnbA8iIe3duy3wd+E5OIYsVsWxGecr27TL+eq8gwJRnO/r2EIUg27Dqy7FPFwImAwKaITQsnsB/JG9N6xfEqN16UkuvUe9Tb15ITHz55jq9ckcI1/R4+6Cdtw1h3pXnyzqd2Km9ZJKVtDk0BoUF7x5NdYCqjuFhRejM7vXz5rlOuXhHu0nUxetdZp5pGNhAZVp9aCgnLJJjay3aR23s53lS4mNV6gSTqlt4jQP8EH4fEJ40WjBLmMzw2nYVN8GArYfHbVrCl8LeglqfJ4GRhDO48KPZ5ahtD/zr1IAUDG2PsMcMQMPbB2ZAFFqTuLwVwB19eqHJOPp6iJ6PId4ee9ltLhTz7wq0UUSot3kES6Ii39/CusbMe7FVtmssXNUNTHzXIoeRVsVsAF4d8uqLFzSsLkOBT/Xz6ExUaPS/rCUqUsZVtEzNj2bBuy2Rf+CnDD/80JLdDto4OL1pvu72kET1NcF7nclqdbkTI+bl6O5fs1axU6YLZM9zI8hAQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> I additionate a Buffer/Cache with store important objects.

Please refine such a change description.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n94


=E2=80=A6
> ---
>  include/linux/ppm/gfp_types.h |  74 ++++++++++++++++
>  include/linux/slab.h          |  11 +++
>  mm/memory.c                   | 158 ++++++++++++++++++++++++++++++++++
=E2=80=A6

Please reconsider the placement of tags once more.

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n399
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n786

Regards,
Markus

