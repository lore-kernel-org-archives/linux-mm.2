Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C58EF606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BY5wuWdZ
Received: by kanga.kvack.org (Postfix)
	id B3E066B0705; Thu, 10 Dec 2026 00:56:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B15AB6B0707; Thu, 10 Dec 2026 00:56:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A52CC6B0708; Thu, 10 Dec 2026 00:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 709FA6B0705
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:56:26 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EF0E7140605
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:56:25 +0000 (UTC)
X-FDA: 85527013530.04.9E4E050
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0044B120006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:56:21 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="B Y5wuWd";
	spf=pass (imf29.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882184;
	b=V9Yauv8OyeAAgIY2LWwCJUXPGqnhKDPCsCFCDSD4SWmIX5JWOeQ52psc3v86bEzKTyAXC0
	jgT/+3SSddr4xc3mPu6CfkWckN8X/e93ljn3ECr0p2b+KSQsriSNbgSreVa3b1uoOcRDJz
	p0SZWVAieiYsVYeyskEdd31M/57CiPY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+A7ghIPYxnPG5uC7oDxPBcjabz6J+N3nahDdPa+0dSM=;
	b=H9bYyNDJOThIhbs0wmYxBWLs2bP3VphEqL8QPM+BbWn+3VjY4OQFY6MnUit2W72Gp1v24D
	tkkrMlvkqeEiFf/1OwkAdbg0Vbl+THoBUeQwkiFxloKx7+V1GAdQRbh7PfcsMdbU3YF5Ut
	qWVrRBrTfAG5sfQen9q/dP5qRn4GJsY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="B Y5wuWd";
	spf=pass (imf29.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=+A7ghIPYxnPG5uC7oDxPBcjabz6J+N3nahDdPa+0dSM=; b=B
	Y5wuWdZ5M0gKo6ZazfE87CA5yynHktKlL0Oo3c2xSppGRoUie1Azjbc9QGcyxHmZ
	nTeB4aEC4VW9kjTeVliaUsJQWgWkXojkqLjA6X7f6xsaKpjHI6na0XEtnA75TgVQ
	DS9+Zq29PGWCZMdtLZnRNAhZFBc66a8mS8Q8nu0/9Y=
Date: Thu, 10 Dec 2026 13:56:05 +0800 (CST)
From: liujinlong176  <liujinlong176@163.com>
To: "SJ Park" <sj@kernel.org>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org
Subject: Re:Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring
 calculations
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <20261210032402.96586-1-sj@kernel.org>
References: <20261210032402.96586-1-sj@kernel.org>
X-NTES-SC: AL_Qu2SBPSTvUkt4yeQYekdmUoQg+88WcOys/ok1Y9Rc/kEuSvi4jI7cFF+P0fc7caJFQW1rxa9ejl0+ORXUqJD1wZ4zXUiH9xfnzMQ2og2HQ==
Content-Type: multipart/alternative; 
	boundary="----=_Part_65178_429365163.1796882165791"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <6840e4d4.43b3.1a25e85f01f.Coremail.liujinlong176@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:bygvCgDnj6n2Phprhv5_AA--.10355W
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BYuQWsaPvYn1wAA3Y
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0044B120006
X-Rspam-User:
X-Stat-Signature: i8wn6utuncok8bh45wwnt6uswswwibwg
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796882181-819062
X-HE-Meta: U2FsdGVkX1+SYvyFKQ8zvlI6SN0n52O2xWyImDcB6icV9UNitLBtaCK5mVb3iAiI1pTMJYWTPKmabs2rYh/eCo+C7kkUQ5A5NjDGBKfao0LzcCwUvYvW5YmZIBNburjJRt6UcijFkvStUaugR0PLxmi8WLyGl8mygGgeIM2f5Fhm6uCLxHjHxE8YLxNHTcnFsDAzHkKOLV0GUlg6rGbV/4gYo/drxiGb9/6386YamgkfMYrSLW9S568L0eX5Fs9A29iKXokn61lLGW1KBGZQMPCI6o+b3u/lKVMHRPfUEY+0hEoumbBcn3qZEfbJEQl2Yu4aA8N9wA4DcurMSE1hXuABGpXubGZP1fGqEVygD6Ur5RIgeMMhPLT7LDRfOKKI2+Oqwm7nuC9UlDJN9nxJQhCbmeY/ePemqyERW6Ros2amQSTKF1qgQcJsJlEEj1fIhk1dFU9cmGs3kvDz+qkzuCZw3Co3cZZHeuEMsupM11ef8oagiO6vwZkgadck8h7YBR3jLZ2zUk/CgUoWEWzKiXCM0eofdSzVPL3uxPf1va6ayOj1vWyA1GFekK0jFDKqNFzhjb1+SRgzUu2HaKGJ/VgCFFSDYUWxpbYrn1/Art5nPcV6Fp5UmJ0MapiIzs4c24krNFKZHzLkLweoVgWjDCUKUBRlRPOcgJqwWDzQ5O0VQxMQ1tKY36wdUk3wy1ApSNxt4kK49QT2VRxQy79nf2lvh4Knj6Nt2Fxsm429SD9MhxksuaDqw88fLFoQTrG6y0avX0Xrk7iOu7Y4qX7c/Bt5aR8maXV6WSdAmE/rppZyxVOgbLZ4zlUEPW+BPPNl+QZeMr2sPxBPXJqfJV6gJSkr82ssHevNOksOjZ9d0Wdd2Gb5lLkUlH1lHi9QZybn0xvgWlfsxsB8aVFaGrDcZSkYQPIpn2rnMZ7psc/6LvNnBv3vZhhNjMC/vH0W78Db8mm0UmU5IE0Q2Vpwh8Z
 b9BUXAxh
 xa636+5pKiliwzaQCU1s6YLEPO5upcMxvKM8kos/ncOMLHl6hiTFptIKuUFuqp1sRUZ5RPXVKGEhUN2ySjGlfUqB21ZgzqdqWNTgUGkGIQO17/XOZb7DjiaLKYkVa98mtpuXSdVd2Gqy9YJz2vKiEogbcD5PjeerfOrXCAoDPJ/17WZYU8PPePGaqm3cZp6jU8tIumRLfn0rVtgHWyYsKPxA39JXosB3lm9FJ+aRkkewG2gxoNTiY2w3hxVfqrvuCE0ejKLB6oedxLVXOeWOlhNMZO+16LFuHyP5KmTE5qxc4LWwzF9oJt1RvUc+U++lRFRGwsUTt8FmNL6Xo33Ztv++ce5gcSFRKpBKeArmNZyOkFIxmveGMxriAsQ7uri4wA/zRA9PAo2/Q/arNXvOW5znin/cbGjbsr3dzwTHrX6HvhrueAShcqmOElAfhZPgNLpSMNwPxvRH3Bg9YDrqkOF4klTg/dhBdYXOYSY+1ugVWPTSH8PZkB4HYtC1gqBW4N6U15rdMcCpWXs0wwlQZ+BIKmmcojbRN3IdRyHnhB5NSRM9j04cVD57UglDm3eBM+//PjUSexGlkKO9iFMXYlZYKPb7gGPamsE5zP4PPowlmhWUwIa/hB/qQMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_Part_65178_429365163.1796882165791
Content-Type: text/plain; charset=GBK
Content-Transfer-Encoding: base64

VW5kZXJzdG9vZC4gSSB3aWxsIHdhaXQgZm9yIHlvdXIgcmV2aWV3IGJlZm9yZSBzZW5kaW5nIHRo
ZSBuZXh0CnZlcnNpb24sIGFuZCBrZWVwIHRoaXMgaW4gbWluZCBmb3IgZnV0dXJlIHN1Ym1pc3Np
b25zLgoKClRoYW5rcywKbGl1amlubG9uZwoKCgoKCgoKCgpBdCAyMDI2LTEyLTEwIDExOjI0OjAy
LCAiU0ogUGFyayIgPHNqQGtlcm5lbC5vcmc+IHdyb3RlOgo+SGVsbG8gbGl1amlubG9uZywKPgo+
T24gVGh1LCAxMCBEZWMgMjAyNiAxMDo0OTozMiArMDgwMCBsaXVqaW5sb25nMTc2QDE2My5jb20g
d3JvdGU6Cj4KPj4gRnJvbTogbGl1amlubG9uZyA8bGl1amlubG9uZ0BreWxpbm9zLmNuPgo+PiAK
Pj4gU2V2ZXJhbCBtb25pdG9yaW5nIGNhbGN1bGF0aW9ucyBpbiBtbS9kYW1vbi9jb3JlLmMgbXVs
dGlwbHkgdmFsdWVzCj4+IGluIHVuc2lnbmVkIGxvbmcsIHdoaWNoIGlzIDMyIGJpdHMgb24gMzIt
Yml0IGFyY2hpdGVjdHVyZXMuICBUaGUKPj4gcHJvZHVjdHMgb3ZlcmZsb3cgdW5kZXIgbm9ybWFs
IG9wZXJhdGluZyBjb25kaXRpb25zIHdpdGggZGVmYXVsdAo+PiBwYXJhbWV0ZXJzLCBwcm9kdWNp
bmcgaW5jb3JyZWN0IHJlc3VsdHMgZm9yIHJlZ2lvbiBhZ2UgdHJhY2tpbmcsCj4+IGludGVydmFs
IGF1dG8tdHVuaW5nLCBhbmQgcmVnaW9uIG1lcmdlIHdlaWdodGVkIGF2ZXJhZ2VzLgo+PiAKPj4g
UGF0Y2ggMSBmaXhlcyBkYW1vbl9hZ2VfZm9yX25ld19hdHRycygpIGFuZCBkYW1vbl9nZXRfaW50
ZXJ2YWxzX3Njb3JlKCkuCj4+IFBhdGNoIDIgZml4ZXMgZGFtb25fbWVyZ2VfdHdvX3JlZ2lvbnMo
KS4KPj4gCj4+IFRoZXNlIGFyZSBpbmRlcGVuZGVudCBmaXhlcyBidXQgYWRkcmVzcyB0aGUgc2Ft
ZSBjbGFzcyBvZiAzMi1iaXQKPj4gb3ZlcmZsb3cuICBUaGUgZml4ZXMgZm9sbG93IHRoZSBzYW1l
IGRpdjY0X3U2NCBwYXR0ZXJuIHVzZWQgaW4gZWFybGllcgo+PiBEQU1PTiAzMi1iaXQgb3ZlcmZs
b3cgZml4ZXMuCj4+IAo+PiBDaGFuZ2VzIGluIHYyOgo+PiAtIFVzZSBkaXZfdTY0IGFuZCBtdWxf
dTY0X3U2NF9kaXZfdTY0IGluIGRhbW9uX2dldF9pbnRlcnZhbHNfc2NvcmUoKQo+PiAgIGluc3Rl
YWQgb2YgcmF3IGRpdmlzaW9uIGFuZCBtdWx0X2ZyYWMgdG8gYXZvaWQgMzItYml0IGxpbmtpbmcg
ZXJyb3JzLgo+PiAtIEFkZCBtaXNzaW5nIEZpeGVzIHRhZyBmb3IgdGhlIGFnZSBjYWxjdWxhdGlv
biBpbiBwYXRjaCAyLgo+Cj5Vbmxlc3MgdGhlcmUgaXMgYW5vdGhlciByZWFzb24sIGdpdmUgdGlt
ZSBmb3Igb3RoZXJzIHRvIHJldmlldyBhbmQgY29tbWVudAo+KHNheSwgb25lIGRheSkgYmVmb3Jl
IHNlbmRpbmcgYSBuZXcgdmVyc2lvbi4KPgo+SSB3aWxsIHJldmlldyB0aGlzIHRvbW9ycm93Lgo+
Cj4KPlRoYW5rcywKPlNKCj4KPlsuLi5dCg==
------=_Part_65178_429365163.1796882165791
Content-Type: text/html; charset=GBK
Content-Transfer-Encoding: base64

PGRpdiBkYXRhLW50ZXM9Im50ZXNfbWFpbF9ib2R5X3Jvb3QiIHN0eWxlPSJsaW5lLWhlaWdodDox
Ljc7Y29sb3I6IzAwMDAwMDtmb250LXNpemU6MTRweDtmb250LWZhbWlseTpBcmlhbCI+PGRpdiBp
ZD0ic3BuRWRpdG9yQ29udGVudCI+PGRpdiBzdHlsZT0ibWFyZ2luOiAwOyI+VW5kZXJzdG9vZC4g
IEkgd2lsbCB3YWl0IGZvciB5b3VyIHJldmlldyBiZWZvcmUgc2VuZGluZyB0aGUgbmV4dDwvZGl2
PjxkaXYgc3R5bGU9Im1hcmdpbjogMDsiPnZlcnNpb24sIGFuZCBrZWVwIHRoaXMgaW4gbWluZCBm
b3IgZnV0dXJlIHN1Ym1pc3Npb25zLjwvZGl2PjxkaXYgc3R5bGU9Im1hcmdpbjogMDsiPjxicj48
L2Rpdj48ZGl2IHN0eWxlPSJtYXJnaW46IDA7Ij5UaGFua3MsPC9kaXY+PGRpdiBzdHlsZT0ibWFy
Z2luOiAwOyI+bGl1amlubG9uZzwvZGl2PjxkaXYgc3R5bGU9Im1hcmdpbjogMDsiPjxicj48L2Rp
dj48ZGl2IHN0eWxlPSJtYXJnaW46IDA7Ij48YnI+PC9kaXY+PGRpdiBzdHlsZT0ibWFyZ2luOiAw
OyI+PGJyPjwvZGl2PjwvZGl2PjxkaXYgc3R5bGU9InBvc2l0aW9uOnJlbGF0aXZlO3pvb206MSI+
PC9kaXY+PGRpdiBpZD0iZGl2TmV0ZWFzZU1haWxDYXJkIj48L2Rpdj48ZGl2IHN0eWxlPSJtYXJn
aW46IDA7Ij48YnI+PC9kaXY+PHByZT48YnI+QXQgMjAyNi0xMi0xMCAxMToyNDowMiwgIlNKIFBh
cmsiICZsdDtzakBrZXJuZWwub3JnJmd0OyB3cm90ZToKJmd0O0hlbGxvIGxpdWppbmxvbmcsCiZn
dDsKJmd0O09uIFRodSwgMTAgRGVjIDIwMjYgMTA6NDk6MzIgKzA4MDAgbGl1amlubG9uZzE3NkAx
NjMuY29tIHdyb3RlOgomZ3Q7CiZndDsmZ3Q7IEZyb206IGxpdWppbmxvbmcgJmx0O2xpdWppbmxv
bmdAa3lsaW5vcy5jbiZndDsKJmd0OyZndDsgCiZndDsmZ3Q7IFNldmVyYWwgbW9uaXRvcmluZyBj
YWxjdWxhdGlvbnMgaW4gbW0vZGFtb24vY29yZS5jIG11bHRpcGx5IHZhbHVlcwomZ3Q7Jmd0OyBp
biB1bnNpZ25lZCBsb25nLCB3aGljaCBpcyAzMiBiaXRzIG9uIDMyLWJpdCBhcmNoaXRlY3R1cmVz
LiAgVGhlCiZndDsmZ3Q7IHByb2R1Y3RzIG92ZXJmbG93IHVuZGVyIG5vcm1hbCBvcGVyYXRpbmcg
Y29uZGl0aW9ucyB3aXRoIGRlZmF1bHQKJmd0OyZndDsgcGFyYW1ldGVycywgcHJvZHVjaW5nIGlu
Y29ycmVjdCByZXN1bHRzIGZvciByZWdpb24gYWdlIHRyYWNraW5nLAomZ3Q7Jmd0OyBpbnRlcnZh
bCBhdXRvLXR1bmluZywgYW5kIHJlZ2lvbiBtZXJnZSB3ZWlnaHRlZCBhdmVyYWdlcy4KJmd0OyZn
dDsgCiZndDsmZ3Q7IFBhdGNoIDEgZml4ZXMgZGFtb25fYWdlX2Zvcl9uZXdfYXR0cnMoKSBhbmQg
ZGFtb25fZ2V0X2ludGVydmFsc19zY29yZSgpLgomZ3Q7Jmd0OyBQYXRjaCAyIGZpeGVzIGRhbW9u
X21lcmdlX3R3b19yZWdpb25zKCkuCiZndDsmZ3Q7IAomZ3Q7Jmd0OyBUaGVzZSBhcmUgaW5kZXBl
bmRlbnQgZml4ZXMgYnV0IGFkZHJlc3MgdGhlIHNhbWUgY2xhc3Mgb2YgMzItYml0CiZndDsmZ3Q7
IG92ZXJmbG93LiAgVGhlIGZpeGVzIGZvbGxvdyB0aGUgc2FtZSBkaXY2NF91NjQgcGF0dGVybiB1
c2VkIGluIGVhcmxpZXIKJmd0OyZndDsgREFNT04gMzItYml0IG92ZXJmbG93IGZpeGVzLgomZ3Q7
Jmd0OyAKJmd0OyZndDsgQ2hhbmdlcyBpbiB2MjoKJmd0OyZndDsgLSBVc2UgZGl2X3U2NCBhbmQg
bXVsX3U2NF91NjRfZGl2X3U2NCBpbiBkYW1vbl9nZXRfaW50ZXJ2YWxzX3Njb3JlKCkKJmd0OyZn
dDsgICBpbnN0ZWFkIG9mIHJhdyBkaXZpc2lvbiBhbmQgbXVsdF9mcmFjIHRvIGF2b2lkIDMyLWJp
dCBsaW5raW5nIGVycm9ycy4KJmd0OyZndDsgLSBBZGQgbWlzc2luZyBGaXhlcyB0YWcgZm9yIHRo
ZSBhZ2UgY2FsY3VsYXRpb24gaW4gcGF0Y2ggMi4KJmd0OwomZ3Q7VW5sZXNzIHRoZXJlIGlzIGFu
b3RoZXIgcmVhc29uLCBnaXZlIHRpbWUgZm9yIG90aGVycyB0byByZXZpZXcgYW5kIGNvbW1lbnQK
Jmd0OyhzYXksIG9uZSBkYXkpIGJlZm9yZSBzZW5kaW5nIGEgbmV3IHZlcnNpb24uCiZndDsKJmd0
O0kgd2lsbCByZXZpZXcgdGhpcyB0b21vcnJvdy4KJmd0OwomZ3Q7CiZndDtUaGFua3MsCiZndDtT
SgomZ3Q7CiZndDtbLi4uXQo8L3ByZT48L2Rpdj4=
------=_Part_65178_429365163.1796882165791--


