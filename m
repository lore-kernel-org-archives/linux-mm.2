Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1827F606A685
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 22:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZoLr5st
Received: by kanga.kvack.org (Postfix)
	id EF2F06B00EF; Tue, 29 Dec 2026 17:15:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA27E6B05B0; Tue, 29 Dec 2026 17:15:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6CF66B05B1; Tue, 29 Dec 2026 17:15:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B11C16B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:15:42 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 16463160A15
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:15:42 +0000 (UTC)
X-FDA: 85598428524.04.E285F3C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4AF241C000E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:15:39 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dZoLr5st;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798582539;
	b=8Dt+L/QEaNW6Jh/GpAwaDiLOOYEI+n3lPn2iR0YtnoO/WIwLo6Xss6p2/yJmO0Th9cXwXh
	pCwwvK3b0UKo69b6FafTYPMp/JRSyYvUvUFPTRnk5c/hw4X4t02skLftqbl88jx767EXoz
	2rOA4zddtORF8iBq8YjMMtgEIanf/h0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798582539;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BrzZZkITI27NqvnpjjL5ORGuKOAM1Wu5b9Xv2s3WRfY=;
	b=J0XjErbo2Cnr30dCt6iDZUtoKMEg87rOT82q8QER8zCRksKwHdAHSKz8OSJ+xHH49ZSuWp
	wd3H5L6Ls5hMjIXyAlDLFCbEfFsmA+ex4/yzNaQJsvRwRG3s2/AwDuwgaKk6DvKoLeaae1
	ibD1pL5eZHVxfJ5cx1UvAt5wPa5i5eE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dZoLr5st;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C1B641A2F;
	Tue, 29 Dec 2026 22:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C311F000D9;
	Tue, 29 Dec 2026 22:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582538;
	bh=BrzZZkITI27NqvnpjjL5ORGuKOAM1Wu5b9Xv2s3WRfY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dZoLr5stsOpT+1qq0HbsRIRpSU2EZ5DU+JVZg7uonRkJHsaECJU6HR3SXTf+SpBwl
	 aU4Oih/LldlAaQGl+AS+pBYNjWvlgzN0pU+3vjcCx/cPe0710WWdjtgYbmw/68FMeH
	 fGtwy0ykCFvcIkqAsmLmuKyaq+svA/MpYNh4HEztFyStKzIbfHLW4gn6HPYn1jjSYT
	 yk1GkFXp6H6kUWXhnqZQbc4WmkhpFcVeoo8LGU1yA1DhS0y0nCLScxyYq80HbhEWOW
	 UiYRkL45AAKaIKsROj0rVDtFJjOnPNpVcxoOMbgw9JzyS05ZjDlIKjxcb4++AVLxrf
	 cveKV/bdJcZQw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, 
 saravanak@kernel.org, devicetree@vger.kernel.org, graf@amazon.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev
In-Reply-To: <azIoNZnFL0y9UY8b@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
 <azIoNZnFL0y9UY8b@kernel.org>
Date: Tue, 29 Dec 2026 17:15:36 -0500
Message-Id: <179858253622.942462.8368755536360971250.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1747; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=22r9E19bApsh13VbtJUIYQ1qzWKvJKWlNPwojneAz/g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNDEIJ7wCRCuaAeHudzxUfiXut58WDdUu+FKlZ
 4JQAX+jbP2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazQxCAAKCRC7dyhM23N6
 3l+DD/oDKzRf2JiH1iRQerzH2kxCN0zFKOQqt3L3fS6MJbrOtojx2PhdpWTcg9XmV2WAsLrmaLJ
 9iKir2U+HUE+IYfOSTRxOZQp6TGQKAaA7DkbN1wta2LKAxBP7cC5I3o/FtteX/x68k2QWHhEaC5
 p456uG5IDMTE3DztqRFlYioV/f4LZw+SmesymvJ1t2WfHCAvcICcbS2790ZFh8ZqcXpqZSkch2k
 dSUrx8WPIHAuqqca7AgPtmoLWGSDpU570NDr3vMNaTp8RyIYxtyttSyrJ8P8HLLmCxNJ2P7NbQr
 34Jf489CrlypiIkp/ZalqaXoMVc7xV7+0EBcZHh6tqiPViIz6o9FvrHKds/yDOQyLzLzOzD0hSk
 zhWQSitlKhvy+Vh2OyWUiqGBIduL5lWqaOJe2AM8CVlvdXsYck0gXxx1kur3jrFEit/6A+e7kJT
 SwK90IMwtKpu3xJy1vz+5/hibcpqyYI7zxjuX1Irl8/TdaDFkLIidYb10mQ1SFZskSXAMWpzmmt
 eq7hOPP0DIpcP0o38u9ljIDGZijabLIeHBHuVB/OY/HH6kEV7j7QEIpTp+jE7dGSrsbehm7AJu4
 4fFrHtKOD5CSr+IOH4nRQjZXXxmCSEB/AdEIeVBcuqCDQI7PJbt3ETZ6V9kjZz/j1xrf5T5/cD1
 R6iC9MMRLXBWSEA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4AF241C000E
X-Stat-Signature: sakh9pnquramn8a38dfpt64qnb58bx9y
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798582539-990042
X-HE-Meta: U2FsdGVkX1+xZ/TNBRB4/cm0OOOQ550VsT4wrypNd5PTFoNdLt9+y3SZW0S8/gJvxNcpvetCq8Fh+vLcZJvQh6tu15HMp0ccSgB3DZed4w7danmD2RNKKIJz5wo5iXyDhg0V5Aa07lNQJKqsopFjPhwaO86gHp/E1xxmTCgZFrJy6AVGDDDrKUzMRWwvWoWN5VX2lwKnoI5K6crcw8z7zKgCy95z7vFitsogyJtdRiJH/lGNWsNTfTZtIeqCktQwqJoW6fNj6XudY6OyFlp1ec2WxNjUWB0ETiPgnqtVMjJndGLndMvbQL1dkHbICghM/S7gPILRdreDf8A/VrlmV8hYMkHxQ7NXLSfSxFL7tw8qIKU2T4rUZM7ubOnPMnGxlwRTiIwhkIexURR+HAqf7RRx1r3wHQnfxe9TOyIv9l5prxKq9R0spIsVdMH48I6XRGO//nync3odh9P+zMPaTctv9duzju+AKYCk5b2JW7DseFhOCCUWaeviw1EpIu1hjqNcoHdcqZHAPhN92gRfQvF5bBX2dC+85n409LqK238VHK0GISKh7eya6HpxKKpKzSix/VnEvbPP/K5UXINFEUi7LA4yYKXEkc6n7lusPcgXjyexpT/AmhiliqfbKGqQkJ4foYf7PZ83bkV21sH2kIB+VIu1ad4pUDVZH/9X7Qsd5f3RB3zT8lhnUlvmPFZUMkFgSjAdN+T3hJN4Ao9jdN41dXJcwOLqlJL96A9KubeSjhLUKZaofTJJt7bJDDrryiGQlOVPT4cTTHydX9Ik3MFAJnF5LF200XN9d971BKmnI8hjCoGLOiQENEP9g0A9zxCmqcyNlPk1+JqAWcPRBy4KBLO6IZaY/0GNLok2uOCiFCqJg8NT4a9m8kHQ2rjnlQjrL8t1h0Yqmzkn5X/3mFvJJv9oxu02x+n8bqyJ+E4yCnuLNAVx7HPrgM1yxQHm7Zp+xQ7urcPI/2nvb3h
 2+lRmCOQ
 yFNwcm4F7Sl9YmtEXnn3ow3qetmflC2WsylXjWTmkGnWXKGn89c2+iHXzLV7EYwByp10ef+EhrpmLFrObKsGuRr8jjXLb8WNXiTtzitkqILYmzCOYSQRAfMwHFGQZdO4exKJ1jAMlmLmg+ilvv9sqYyOp9SvlMa+/Vk/4k/qR0F9sCd9vBDjivyXgQc8+Cmm8fOvj3iGWflMvHp2wPdtoqUJp9fzulDBvYWE98zOmls5h/RSfq+PUW6P8/wtKQOcxdpj9/r3ey8u2pfTfSfVjF1frWjhQ/mGwO9iOw0TR5bt82oyjn/rOC5tu3/cYyBqLfPakHkn1Zp1yaAcPi3LjgqSOvYUeT/VMrRRMdyG3y2Zv2w/BMT13/q6LUCl5CITFRunSrF5uSdw/gYQyBJePxTwYJOzQcZBMXvcD1z1LsifVkuL0uyZGiuwH3ZitcJKKxS/Z6Kxs0/Bm363pkd5C7xZgEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-28 11:13:25+02:00, Mike Rapoport wrote:
> On Thu, Dec 24, 2026 at 05:29:38PM -0500, Pasha Tatashin wrote:
> 
> > A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> > properties in /chosen and can reuse the memory they describe. On the
> > next kexec it copies its boot FDT, but the code that removes those
> > properties is compiled out. A third kernel with kho enabled can then
> > try to revive state at addresses that no longer belong to the handover.
> > 
> > Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> > new properties only when the current kernel supplies a handover.
> > 
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  drivers/of/kexec.c | 4 +---
> >  1 file changed, 1 insertion(+), 3 deletions(-)
> > 
> > diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> > index bb4e0d9bfd38..2c5e1edc1ed1 100644
> > --- a/drivers/of/kexec.c
> > +++ b/drivers/of/kexec.c
> > @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
> >  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
> >  {
> >  	int ret = 0;
> > -#ifdef CONFIG_KEXEC_HANDOVER
> >  	phys_addr_t fdt_mem = 0;
> >  	phys_addr_t fdt_len = 0;
> >  	phys_addr_t bootmem_arr = 0;
> > @@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
> >  	if (ret && ret != -FDT_ERR_NOTFOUND)
> >  		return ret;
> >  
> > -	if (!image->kho.fdt || !image->kho.bootmem)
> > +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)
> 
> Can the new case go as a separate if? Would be a tad more readable.

Sure, I will send a v2.

-- 
Pasha


