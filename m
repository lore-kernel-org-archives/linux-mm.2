Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0467B606A334
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=Pwi/9s6w;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=XBDMi0bL
Received: by kanga.kvack.org (Postfix)
	id 1E9E16B06D6; Fri, 11 Dec 2026 06:40:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19A876B06D7; Fri, 11 Dec 2026 06:40:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D8186B06D8; Fri, 11 Dec 2026 06:40:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9ED096B06D6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:40:27 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 20F75409EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:27 +0000 (UTC)
X-FDA: 85531509294.09.F4CEA99
Received: from c177-15.smtp-out.ap-northeast-2.amazonses.com (c177-15.smtp-out.ap-northeast-2.amazonses.com [76.223.177.15])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6A4BF4000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:25 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chinamailserve.com header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b="Pwi/9s6w";
	dkim=pass header.d=amazonses.com header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=XBDMi0bL;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of 010c01a264e77f8d-3da816cf-7ce9-45d2-8a30-a7121cec0916-000000@ap-northeast-2.amazonses.com designates 76.223.177.15 as permitted sender) smtp.mailfrom=010c01a264e77f8d-3da816cf-7ce9-45d2-8a30-a7121cec0916-000000@ap-northeast-2.amazonses.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796989225;
	b=j/GP5aDjhTW/92ktaJgJGBdBDM85ZY1RelYwUHVRaeVxuYfXE8Ys2Da2pPVPszVZu57kuC
	rR7aYy5M5FCauovvNmZAEPR5uFhOpy2ptwRj/nRpbuUn1s1yTd3tgnVPoIPYLGNe7xdRcZ
	uPS5vDwUCqtxZsMo03zyd4indPluXdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Zir4IjYOAcmlZpq7JJUMKaxisO0mjUbvKfogob1Q0vU=;
	b=ZEzz+m4e32YRjunLMyk9Vi3CzK9zfSLBczRU4DJt1MpNb08vEus/AVoArg9IvqektLX2HW
	ML1Mg4ql57uR4ZhTUXqidr1zhtnMSMUs5Mo1PchjSmWMBvOeL7aK7DhknMmNGMNPtbHLKc
	3fwEJBiLmkI61k0wTf1CnTcJJBQTWBo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chinamailserve.com header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b="Pwi/9s6w";
	dkim=pass header.d=amazonses.com header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=XBDMi0bL;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of 010c01a264e77f8d-3da816cf-7ce9-45d2-8a30-a7121cec0916-000000@ap-northeast-2.amazonses.com designates 76.223.177.15 as permitted sender) smtp.mailfrom=010c01a264e77f8d-3da816cf-7ce9-45d2-8a30-a7121cec0916-000000@ap-northeast-2.amazonses.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796989222;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=Zir4IjYOAcmlZpq7JJUMKaxisO0mjUbvKfogob1Q0vU=;
	b=Pwi/9s6wNLFlEJG1ROL5lnRAzKrJw3f8FaPQ+b9yY4UVyOWzw/gYyz9CgfiahqHY
	7lWmIyZubcjpv1sXL79eI2FhoGLIIVE/Bohz+3PpsT4VXykzjsjXxDKruJ7CWdaDtmj
	+1Mr7pnSXcYZRm8upK0qI3/LCfxbWRUBcOTj70dyN/ULwSibY0PKht8tC4ZWku+ZPRE
	nMgEyDvj0Iitk8SwvbH6uitmJw9sRpDAtHdH+d+inxFnQtRreyPgHVSQu14rZCq23P5
	y4YIrkvPF9USsmic0ummAz8zs/llnpHxbdvlDRC4E7xwQa7A0Ke0Bs4dBdqV2VUSIL9
	wYEA4/99vg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796989222;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Zir4IjYOAcmlZpq7JJUMKaxisO0mjUbvKfogob1Q0vU=;
	b=XBDMi0bLizLJZMRLWB/RWfeQnnXym6VF9L6KzSMVDavJ/FlIKgS98BQWUT4iIZ27
	jtmKW/bZDiTCowv9+Pne9oeo1JWvJ8+fbrW6PkXhvBTcT36QVRiJUOzPaFII6Asykrf
	xd5HgZ1xUuaB4pC6pgzCyR3QIgMLGH7TunMYCxic=
From: Accounts Team <accounts@chinamailserve.com>
To: linux-mm@kvack.org
Subject: =?UTF-8?Q?Your_AWS_account_is_pending_suspension=E2=80=8D=E2=80=8D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010c01a264e77f8d-3da816cf-7ce9-45d2-8a30-a7121cec0916-000000@ap-northeast-2.amazonses.com>
Date: Fri, 11 Dec 2026 11:40:22 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.11-76.223.177.15
X-Stat-Signature: on9fh3bhm8x9ocyznhjssbqziytzzmcr
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE,
	URIBL_ABUSE_SURBL autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6A4BF4000A
X-HE-Tag: 1796989225-521425
X-HE-Meta: U2FsdGVkX1/fuABqYNFF5Y1DWpwwx1c0EJAVOcMpvyUMDBl0/rw6lSIwW0+Dyje60JoscWy1vvrydMTBQgZnAhRa3sPHwRKii1NX/IlEwUB/tmYWNBTsJIOJ339FNRQjSxoVrK/MUrlmPOTQBWtNxPn/88RzGfJRIhDfQToYcuYteWTACQVc7syaOLvDNt0bZzr8wDb6ojHt4IV4bnXnidIskRpXyr3TeOZUCUX88ZOgXOsqz+qztq3wbBTDPPGwpxJkGDhoRxvFMaLg4peI0LPiFQ/f8uoYxV0NloHJGn5cTILCsnW7OeMHkQZTHBpkBoTQ3zpSwnYjlfOtf3Xs5WX4BWjKyBPDlhDFfzSh5sIHG/ANnyb6tDLDxzx6DyHfYoTGIiwleH639x0pZqvwb/8Z3G5dzL2npC1hTAAjxEIYAvy4I1csOOKH5DZiUzRcF9npahCWRsWiyH3I1P+p9XGSK5n6DcU6zaUI+mMiEM3O6GlTmh6h0Z988ro5vk5nmEArUKrgoLdvAcUeM2mlRKUe9bIzlgdo0uC96RjXGtZHcE0m2u3r5j+t04wn+bejYH7NhwsZqWDqrZqlfAILUevgu0f381p8sA1OcUAxQ4o5rF/Wn82z3POOoMZnUtBCrgyZok0+TkbMTLBdI/v3n3zVFrQ94+3FFTtZqcRoiNnMdqC54lsVIPk/vyOVw7W48pmGoCjJRtw14hIerWgDqK1fydeWItCfHV+BKxqG8O2aDnehMuBMv9hCUKsDR4tRQmwFOnlyn2E6iHoLbmNKN+zyTgi6j/FDHDJRxgx6acuWp0YV6Vzj6fF7dQeARV957DP3eNe6xXYntMaDbptCPhu4LA9aAs98xkRs7xKHn0Bh/U8i5900DWXc7vvCm1cDs4YuSYx5sReX+sa9dWXiLEiGFa/Bm1rYzBcRQIwEMVkbZraG7b8r6qtlKAF7oIm9zz+M22GgTHK9chXgOVG
 5RZz+7hz
 cKZMxUdD3g4Ymo/he/GQWmRwKQPhVhqgWEtMjZyU/yPKMCRRdrj3njUw4nulH3cQCAGSTbLwhDFYF8zNpnm+TQU3E4bLcOdsED+GpGMgQTjvXfwc8iWmtmMT+dnKVvTLYaFmMqNJjnvvDnKEh3KyTduQiICPoXOdGZW/QxJQAHl6qZL08Af6M9xTuhQeJJQZoMZh7VuvTlrbvoKKOcFtJ8+ZqnvOiaNZqSlHATBywpUVdDsafO2J/dvPm6bfEqzkoi9s9f6lNuMjMCEXep+Im0oAe0zHECP796CUndzTkwH7IRVYt/eLc24s8vPkiExao/tIHlSPM5JkwWKoTb6/mK/1iVYIfUMfQr7biZaYmUW0rjIyob2Xk1FG24ccltG/RzaW2EI2odm/la1xlERl7gCzTxN856K2KiaIneOxNtdQhRpbu3yY4qr4FM9LM7r5/EITM7usrQCjwIcA9U6K5CDLLKou010kWPhcri13kypbj9a2Bp+4r8vPljckfI3JWPck4yVg1SdUjk+HGutBCUmnfgm7vwtF+FLM64FYhY1SGcuKc7nko3wXVAoGmv7T2L+5RTbx7iIgKlAsVWDL1YrgMaP5MeeYJoL6GLsopkw8VKY0HT9nZ13Cuq9wUv/XbxaYa9PejH4RXZT3zcO/asagCFUN5NqkLH4x5aHxjNKia7vJ1YV60J1EuxsOwz/ztbHb7bR1xoR+y+D8Sy27WNqyvFL34kmPzJKOCfFa8KE33G+MjER830YAjHryBKe+i9YTfGaZ+XE+oGxhzowfeVm4C0LDSInSxHTh4InmCCWhMVjml+Y752ZTMRbDdFF9GQKxMmhix5S4k/4E4LTEzf4Bq3Lwq95GvSP1Rujh0dFaUYsupTQ+rG+AfBdom9RtK0qVfLobUWr38mo2x854KSb4SrFnIpTW4I3re2L7WFE+bdinXLzungTfHqs1gz+4/XXVs/MgB6HeuZYGmO/vQzEemgqrM
 9cl3N5tI
 v1rAsFnGRSaBlVQClGGGI4tYmqM/CUSOtB0PwJpwd6cu4uMYmd0gWGeIr4FcHmTaDCC1GcWFsPxGTBpRWKcuz6V4DIw03FLm6qFxE0NO2+9OWwM62xuSwk5jT8ndeYzlin1nBBk7spFLavFHTfAEYAqH2CQtfoHEdo9ccTA0idKTCTvT5AP0z4IDPBjlH5T5PAWksSOKjeQt/h9we6vE/O70v0Q22/G9jZnLOBA5kVpSMubl7bXkGPMfnk5YOpjx26gafWpFpuHzcgdHcSIYbHfl/w3os9YH3c4PS2ocVg25GEPB+SZs3ihn9MMxu7yqHxhRnAF6E+A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Our records show an outstanding balance on your AWS account. If the balance=
 remains unpaid, the account will be placed under suspension on 17 December=
 2026 and all running services will stop.

To avoid interruption, sign in to your AWS console and settle the outstandi=
ng amount.

Kind regards,
Accounts Team

https://us-east-2-billing-notice-5f7d.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8D=E2=80=8D

