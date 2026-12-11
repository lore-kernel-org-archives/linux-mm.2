Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97EDE606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=fiB1zM43
Received: by kanga.kvack.org (Postfix)
	id BB63D6B05B0; Fri, 11 Dec 2026 15:07:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8C086B05B1; Fri, 11 Dec 2026 15:07:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC9286B05B2; Fri, 11 Dec 2026 15:07:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8E5AF6B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:07:47 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 20215140B2A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:07:47 +0000 (UTC)
X-FDA: 85532787774.27.69A82BE
Received: from mail-200168.simplelogin.co (mail-200168.simplelogin.co [176.119.200.168])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1DEC5180011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:07:44 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=fiB1zM43;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1");
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf24.hostedemail.com: domain of sl.lmysyibrha2tgojvge2dknbmeazdmmbqgqydoxi.sjymalvzynl7w@8alias.com designates 176.119.200.168 as permitted sender) smtp.mailfrom=sl.lmysyibrha2tgojvge2dknbmeazdmmbqgqydoxi.sjymalvzynl7w@8alias.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797019665;
	b=2aLUupY4ZpUf0Jg6KYgqxHIiDnZttmPgyoVP0dfIioHWBK0e4pu8INyZcN7Z1auaHqRPr+
	/OYQ8zc2JW7rBXyVVjyaAh2cvYEiJ+AcmicZdKeYrLrydTGAYAbGSljzCOdkiOwK1SkqLl
	1cAcX7wNFs91o+y0ij349N9yrzeW40g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797019665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	b=riGU2M/Av3snFoxJS0QfTP371xK/VPKL7FF44juI4CmBjEDV9WGpAFt887i813W9f0w4vT
	OHr/6dE7v39zTc9tXns1pU3+6Bfh5Sd/cS/1qAKZ/ckeE/RfpyYwxpLUU4IPZUAJxd/rfJ
	f6m7tusqpMHiikB5/UHydM+m+mAgFjg=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=fiB1zM43;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1");
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf24.hostedemail.com: domain of sl.lmysyibrha2tgojvge2dknbmeazdmmbqgqydoxi.sjymalvzynl7w@8alias.com designates 176.119.200.168 as permitted sender) smtp.mailfrom=sl.lmysyibrha2tgojvge2dknbmeazdmmbqgqydoxi.sjymalvzynl7w@8alias.com
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797019661;
	cv=none; b=vWQbuta0OqyWEOr5Up9y7+w8SFRZwBeDauJMBfslcbabIEHf/sydvAi9Q0+07eRt9jUI+sF7UwKhL2KBKtalX5iXb89chwvrUa4+tssxZTVbqr04ts7AC4GR+Rgh9WrwGk0Hs5wytqjzOPtrnx7R6lCLka3Dwk3Y5ZLw6LH9OuOUbkudSJhX2zxWfrCZWO6ocALTRUA6O5yyXTYJLY+rV1kOVBlozBZfqc3p4tlr7iCqXXNnWNTvADI1yn3cFQFz9Yu6BJgLAilm/7EyCWRBBRHTrjrpOMtSkJ1Th9cTrkBDOM0B7zQNkgi5fFgNVRgpdjzv/ITqAWzsCw+rphwutg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797019661; c=relaxed/simple;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=2unsczpipTbZgRstHzaLhLcdGujF1DJjWna/VKvce0oPaordzJsZRV/wfQyy+/FxS6g8W5ZRBjvrvdwJtMMfvSF8XrCsRhlG+n0WWEoJ4hQF/NFmG1eBVP+hhzOQaxbCRfJgTsyZB/X+txOvQdCMRuZfwZlj4HQv+7TzgBvi39jfDiYaIKzrrrIC0tDqty0ZmVssg3nQv0y9hUqV1EASfOa9FWuuwJQf63PIEq0Hea1x8cDZY6S87SoU7/AwAo2eZNJKFSMI+SdHz3FqlX3VEk/0cO92VesV2j95pnAO+tvcO8UMFeG+Q5t3w7uRN60fhy/IfYJNcHz8iF6k/UqCPg==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797019661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	b=fiB1zM43K7Av5ohX7QSZtHBIblusQVjr48MubvXp01YsXYmmus8t2hLhqEY/c/fm8DwDA7
	Spd+fEE6FvAICHf2ycxZrR2Bw+kt5WWQYPGwqPgL6KkkpLYUmWlpC71OEEGrkZDorQyfXQ
	7bwlImqmU7hRWHclZbYYluM4TephZEo=
Date: Fri, 11 Dec 2026 20:07:30 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179701966063.7.4608772741601792994.1853951449@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1853951454
X-SimpleLogin-Want-Signing: yes
X-Stat-Signature: arhuxy37ypngbr89mrid3nwhtzymyrkh
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1DEC5180011
X-Rspamd-Server: rspam07
X-HE-Tag: 1797019664-618651
X-HE-Meta: U2FsdGVkX1+JtSm+BubLCMEGB2fcRroHXvwFAZDxQfgPjHGAjHj4WUT1kwX7bxsADGzcQKcjr0sNlEGm0vpAhVwIg1x3/8A7mSD2I0o9vrI1W+W6aB0LHju8w3dE/ZJBw2uIGJzebfss/ZnYDpTOWk6KbwDo0mLVUMu7HnBAI/x0t0cmO6eh4x4k2arP9lV1vWPN2urHwcBNOfDGAw0WpdpppUnGNORS82QSwCo+XoyFHzNVonMLOsZesdo3MFky5nv6FsTLCMZvg+6NfEclrnq5hzfMDC4EiKVK5SMhgxU/vLKEkLo2NeddyEQ9/85R2A4jKx6AfhANdu6LC665wjGs/vdRn5iAp8qKXzWyOFzkdcPiMvJ5gLrz+OxbbftrVnqnLlPHba44j+xXUGFYHR8+J5khP9F4IkjCOZbxuNCbTuQJ0PLYaSYBN8htLsCh/EGgTajazNOYWfX9nAsT5Y89Gnoj5z5KorZnww+bosAh57m+q/r9pdChFeF9r1YO4KrJOPg9lyny64UyHkOK22g6LucOHMYHFeZDTpgVon5jmdNFusUfbVwuXZYJps4ort8i7iynZRSxpjED1T8jKWOnKq87Fn1qwBNEmC1NIOjNfmMZDyiJDweKIyuslq8NVVQ8l6pg8kwPuzltblIRnQWlUvJrRcjMGQwiICw1Xb6dgywBZF8mKZ1UHKNNBkmtAe4FIhdLb2/OI9PA9sgzhKXTXA/GA6cpiUauP3jFRLUqp2m1H20EwcSpuKLtkvtersk0pI6yFsvh+0XMBqPV8jtvQ8hRGQgbTFNIueNAIcbGRWlWsKZoBgX8D8Algzsa/xOhlFVmABKu9IuSmbF5ljTww6HFI3iybisQdb6KtFz/Nl3ZmYHJzNlGmKHQtm2eHWrVfVJj15OqDcn+66YAmQqyxfY4sheYrXWjbki8uE4NU+lYujGV0W3M5rV3UkJzXLTYauOEgG30I1YZo/2
 sPi11qGe
 3HiG1lcdUhXnJfNPvh2XOk6c9pY+mukxMbDZvmkEIv2Rltious5lclWhtUGHdBnygkYKrGVNW9gTjdE+jXv4MTDsgW4mFXdp3uD7JQX3lizzK8qoAbnVQsNDtYAERy89Cs2gzu4OUB7CmtqNBkaDqOKyQg1Un5KCan9oOT+yAIuaoFpjU2MTlHaOdfzcd0fNL3OSsphwfv/ITM9v7b2l9Z6MNoivnFyx3yqKtZhj0wkVZPpM+lfhuXlXGPMQTH/+19MtR073eJS8Tex6jbKOIv2rLHELczlW4dF6p+vI4j6bo0XTa7s9fVIwgObc3GuMksF1WAEZXGtr3/fTE76s+PF+NxFdzpSqifqyTBXEirmlNoXy1iSH88ImGfA95rIgrG9yrtG2vFWzE/iQ0yv8gy6lFamQu9FO0gNvfZ0HjIB9p0X0LRIhmPIdVnJAMHO84ZeXHBGMys9TVZzKl660dmieHq5I55/itxptkL7KwkUcgS2df8JL7cPm5+xSbP1r+Vmv70sS3e2LEYFwDm1+k70ptdcZp9hXwZlkqeXV6E0ATmWmyGpZdLEUH/H4Pil1kHMTYqSQMftah2AnYPOmquXIZjhSUTe7WO8uZFEBLrzRVCzDEDMbkVrU18O1w1QuyU1j4IkS99EIQbyiM3Qh1tKKDdbWpQ4PigdUlad+UpqCcMVMWGQBbkIAMiGpPa+/KcGc/cx/f4R+ckpHx0+yzcwUDvFI8kCxwNYLFS6277mAgxIs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Why on earth would you be running a 32-bit kernel with 4GB on RAM on
> 64-bit hardware? Is this even consistent with the current Debian
> advice for running their remaining 32-bit builds?

I needed to compile something in a 32-bit environment for testing.
Incus was handy for VM setup, but always uses qemu-system-x86_64 to
launch it, which explains the 64-bit part. And I bumped the memory to
4GB since I knew x86 supports it, an I wasn't sure how much the
compiler needs.

Presumably Debian should support that since they ship linux-image-686-
pae kernel "for modern PCs", but I didn't immediately find something
more explicit.



