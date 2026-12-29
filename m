Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 337A1606A691
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnEC0GsT
Received: by kanga.kvack.org (Postfix)
	id D41826B00EF; Tue, 29 Dec 2026 13:08:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF1326B05B5; Tue, 29 Dec 2026 13:08:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD0826B05B6; Tue, 29 Dec 2026 13:08:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9962B6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:08:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 07AF41C411E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:08:59 +0000 (UTC)
X-FDA: 85597806798.21.111EEEB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4B542100002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:08:57 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MnEC0GsT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567737;
	b=ngV58S5UettinzxGPzRPd12vvPdfWXBWTYoj8fwqW/ZHVuszUXmsjFCbpbjmmhsefXvb+S
	0oD4sd9NIbqfa/FwIS9xVqJbJrC3gPKBecjew+x/dg6uxu6R64Vtxoe/eYeIEBsCdJ/ccU
	dQFVkpZNo+BIqU3y2mwnCY7o4/MkdCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dH11OLllO7XXPsDlvvINGAx4hdl/CUBPT94yjYcXx3s=;
	b=ZdPV/HHtSzdRwbpImGVc8psKcNzxrARrVlQJu00RwkT7VJ8rPzwptz732oiGdGdzUjizgF
	RoQ3UNKGrv24oYWdo/UzDTfqiHRk5rtdwiQGAJfODRqjvqfe5LKUUz7sGgk16e0+aW29kA
	EUjGMsX+7S6BgcAXguskRDsh6VDO1jw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MnEC0GsT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22AD460FA1;
	Tue, 29 Dec 2026 18:08:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB441F000DD;
	Tue, 29 Dec 2026 18:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567735;
	bh=dH11OLllO7XXPsDlvvINGAx4hdl/CUBPT94yjYcXx3s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MnEC0GsTaApHuYKuCPxpItGG6REovKrrBvH04gQB8Ypu8NOi4CuWfx3PRx6Ru0nDL
	 t7ya6zre5C98GzyrM34Sp4lnpSyEEa0zW6DvPLiRS9fzfTuUXsTPMNdEfXSDlbTTcU
	 O+DppQSJrxrFXA4G34ai5qwrooXnrXv2hBXfGY3K76QIxh0lClr9yGba8igvnKseuY
	 Rb5D/Z0P7rgw0Y4K8J3KUlAFvnMAPQ8RzNGxtYi8/T13x0AGkPO97ZUFcuVFwqjPV5
	 Hn24dip8M21fSYo+RjP4KtdJgwZcinaV/POdS6P2CxP39rctWh18le58D6h1+RXn58
	 VCiLC0wPC4GHA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/8] liveupdate: expose incoming session state in
 sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772922.942462.7085903241980398757.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=851; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=0crunCKglmf6m5E72SMFN4RT6vGOTGi8Qg7bGegjRKk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/cyRZ61ABWXCbQVgpInDLqC0A+duz74sx9XQ
 V27VOTep0+JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MgAKCRC7dyhM23N6
 3r3iD/9TXeBRa4qOlbtqQEbosqUTdd9vlNlfgL7vOrrC7UKtmbc0bWz99piLtw+BVoYmfV1Ab/K
 2kn6zYw4jxyr25bDdTG2LKg03OkxAJr3XDk/OHo4v3Xrrr9w105ttQnJM/wl4VrOPCYCMtIg3HM
 CuUpOsMNfHAh3s3Jo/gHlH/N4fCEVMiER5RholiZgW+7TCl4m44hTrjHc5z+eOGKHsortHOvh2b
 oSX/JK/CNamsMH61TGx7i+zguYhQatmOO9eNriPCaV/2RMvaNrgatbPNCCQph/xGH7FgDfXJNBc
 J5PbO5bq8xRUOhQLXQ6IEmPDILP73uc6UmumOXTTBPERExvyNYOQk9p8A5fD1kxfFM5LJ7HYIQn
 WJjv/tPcW6W7q+9PtYBaZ7IPSAE5kHSIc1AInJf8KFTZEnNhCVYB02xbUzHaTdj06fKTrof9W5Z
 Mg6iklW7ANsgy25UbTzbe58ww8glInfykrhga/mkLaAMDBfs3gltQfCdQum3ZFo6ST/WKStm7k9
 pFCOC7LTsBkTrJbRsDmuO6eVwJuRtTl6p9x8PIuwgAL+jylGoKpmZtogcGaVPw+7RU774cDO+zJ
 bJ26A1RWdFa2GhCS3DdlKKM0H/IBU3/u6L0ooAKtWWqZpZ6GZ93j9wBVKYA7dsSlZft5llGK351
 OfjZqV/JS6TNpFQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: zhawh8ruwbrcgfdyqizdsimoc688f3z3
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4B542100002
X-HE-Tag: 1798567737-651209
X-HE-Meta: U2FsdGVkX1+RNclSyIR9MizaVnOJNeUz0OWHkjTqeKxgqtnwmsfIL7ModBoKO7zpJ1Zyg3wrrzyNYyl+8xvCs7J/+3A0YlvSUkXGzDavzF64MuoXTF0nFVjKcRaLKsDtvGIo99WlUFOg+DALQhpOVGBp0Weiv6b4xcKhqOQ9VT/fqSQJN8u2p4MXdFewtHCU4pfz1zL709sEhHpxF4NogpVHPeP/Mr2rVQBAAb2WjXsyQf/qCIv9uKo7L7Ja+MWrZ+HTKOUlhsThtGyOLhW3Dl4X7+4aA8PlrDRPFCjxcxnXi6RoLplgnjJk22Oa3qhNSR493K4Z2U5KCSKl3c7e+sobjyz2o8ycRnePBQZYEWXrv+HZ6hWdr7aHUVn9h4DqjoBkJct2QKhoL+SU3xt3n7+IPg4S17r9Ekv6wcPcowIlRcqliRlp0W2dnbHOvZoWs8mOz4ZkEXnTy71QeiS+nTnBpIT4tBcCArqrkzPMDatmA5AsY0PLYcFAQObpEVPfWkWmcsY9ZPpARxWRn74n3cbnzJfoPadOkLOgk8S0N/0acfOkJDkNInqOj1bT+IciVY4LaEI7BsyxKDIdyAh+Qo9A13qBRKPxdpp0s1uSzdgHnlC1xpIvh2CSVpLAK2DWDzoUhICo85kp8hE4mEUyAvjrGO+foqpGZc1IxminI8o0SGEjMriYtX19xgbO6xPZfKC8winJWARobOLuCrf73NrGiOOVXLaf4xLaqG8cmsAJOuN0avFwx1pBmG3QfnhOgxkolWQak10cGlStxOgOGDTZBrBPS2YxQjsvRT0nCz2/Nct1Lgt1o+JzEADdFuNn8qdhXeTbtMkndVYswQzCFZ4vOPYK95IFqTdMqxekNn2//FvWn1vGAx4ZTecKqj6e3vzJaLNN315j9UHqLZKaeviwHh9DK7AqaRAhYwE3w6Q9b3l9sJYvgrG7Ni4SzF1z1TGnxNNpOKvKq2hHmnN
 NT+Qispb
 s+v9ozE5OKli0mUsvhcAu/5x7ZjrEXASXGmehlITBIcKCpFAAcFvRR1gYIGYlE0KGmiSuZa3vMBI7HlTMxJ68P8fM44oOcIAtNxCDmgyVURXMoUyXTd6cz8UgeIuSZ+STJHYKG3Srwo5lp9GXdDbcFUiOklTzoypm2oHoP1MgNdLfAIRpfjEzDyqTbn2f1E82QRzmQU6EX0J4iSJAyInK6izKnvc3DqUdIeVzquu7xeayTZi1ZBdrJThaWD7H0i4Tc0u6Dc/8IIorAHKiJ6kdZhmYhfc3xA5Qq8uU6rK5LGLoxJcZX6n5rhyTFmBrDId9DOvl5gM4x77e8FOuxSrOqIwSf1plPjADbytjzfvvIPDiu9rFZm3jf/+4EagKJQaYxh120WCxKy5x7uFocU7fwZG15eauiTTClDbhCh7NcDPWMVbWrFxFywjTbGWGH6CCev0qXZw/h1rC9pJgVnlPu8MtsA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 16:20:26 +0000, Chris Down <chris@chrisdown.name> wrote:
> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail, and it needs to stop
> if the new kernel can't give back state that a VMM or service handed
> over.
> 
> Today only the process that opens /dev/liveupdate learns whether the
> incoming sessions could be deserialised. Opening /dev/liveupdate to
> check would itself trigger deserialisation on the first open and can get
> in the way of the real restorer because the device is exclusive-open.
> The collector polls procfs and sysfs, so it needs a result it can read
> after the event.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


