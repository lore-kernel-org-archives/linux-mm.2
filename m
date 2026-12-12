Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D4BD606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 10:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=uSBHYpQA
Received: by kanga.kvack.org (Postfix)
	id 3002D6B05B4; Sat, 12 Dec 2026 05:49:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B1A36B05B5; Sat, 12 Dec 2026 05:49:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A1796B05B6; Sat, 12 Dec 2026 05:49:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E811B6B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 05:49:20 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 59275C0C08
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:49:18 +0000 (UTC)
X-FDA: 85535009196.22.FC0FB8B
Received: from mail-200170.simplelogin.co (mail-200170.simplelogin.co [176.119.200.170])
	by imf10.hostedemail.com (Postfix) with ESMTP id 5BD8DC0010
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:49:16 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=uSBHYpQA;
	spf=pass (imf10.hostedemail.com: domain of sl.lmysyibrha2tkmrwg4ztombmeazdmmbrgi4dsxi.vftv3fzxul24s@8alias.com designates 176.119.200.170 as permitted sender) smtp.mailfrom=sl.lmysyibrha2tkmrwg4ztombmeazdmmbrgi4dsxi.vftv3fzxul24s@8alias.com;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797072556;
	b=HsX6rkmeTgp0isQIPStPCAc2C7hN4rDAXG/eqiT9YnNz7wzWE66A73GKEkJ9Zv/XpLyVCs
	EpbIEGPqCWMbzYvskBel9dIkJioUT7MZtSM8Tqs7V7r4k3f1ED1ijk3VVVMSGsh0vpl80y
	B2VjtwMphJ9U/Pe/7mt1CyVQOGRMDew=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797072556;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	b=pZF3Un2oMidLfNpdveeS1sPLsBj+dbY6Qe03KuQ8SHx1fpqIRxu3YSY4XqnW+FNCaAOuQf
	SGVEIlt6CGMsXdcPh2ISI2mOZbUrmkai5GidtrlrlppfciUT6chwVdYcgJ0AdSE21THTDA
	eKqGVIJ9uZTbA96bepRH+u1s2n0jRo8=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=uSBHYpQA;
	spf=pass (imf10.hostedemail.com: domain of sl.lmysyibrha2tkmrwg4ztombmeazdmmbrgi4dsxi.vftv3fzxul24s@8alias.com designates 176.119.200.170 as permitted sender) smtp.mailfrom=sl.lmysyibrha2tkmrwg4ztombmeazdmmbrgi4dsxi.vftv3fzxul24s@8alias.com;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797072554;
	cv=none; b=UL53UQilBHatPoCq9M850wem7MdtuQeySRPZZNoa2UtiSz9QXOOUeUW9d+UfSUx+L9lgMbHIsXbWwl591rLIY7b5QQItuuI1c7e4mH0XKzEobaExtOHTuFPw4ZSaULNVQwc8ObZoDLTihgvewBNz8hderV7tX8uF0Uk0GtonP+wo4gqXplEzNBxTyBTAAhErcgv3P95pl+nU1PLWo2OfSW3CXdeuKrP127h2l6974l591bVy3FTbRQBcFy+LAXREGwjTt60F2Q380n9BRremfPC1526/EO+yOfyv8AESdurgqHM/0ujHPFSnPb9VmrWewhvv6W5xmrT1pUkFQ0pHGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797072554; c=relaxed/simple;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=JG0g/crHkQCwy3NtTV05wwLkrdIjwibpGpDEo/NUxFMEXSItTX6cDPyBd38LTZAm92k0c0BthLgJRTUwXUWk+TyMtgIPj9T22E3s/b/qh456PxCOE65/cMNvUVx8+viHpTmHHIDSlCXb4f/v/Zc+HfKs2UnmWWWOnuWdK+hPruCSe/lW8J+d/JHKYjKjaHAXnOVabea5pToBoA6pxKMYh1+y8uEZ47okZ8QTeWDCK7SguVdfbZuEI6XcU6vnI+BqfReFqqbFNci0+pv+SHbohTy8g3bLeSRgoX1x+fU1bsFTu6tenM6KiTOL4lLRE1XiKiicldY7jgaAcKHhIA+qVA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797072553;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	b=uSBHYpQAU4ZxcX2xLMgUaZV2qq1Vr50N2k5bhw0VRdRIkDjc11QHfRBTBybqqm81j9H5VS
	6/ZE+hW15fBaQzOPYJ16ul+dtgy01UoQPZIqO1PtLBrb4DMYWOBtzfemyRVOAruYYETgYT
	rS3Iypr4p1dIP77gSNqMWwsBXuN0iHY=
Date: Sat, 12 Dec 2026 10:49:03 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <179702693895.7.17627505963965946384.1854226271@8alias.com>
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
 <akpm@linux-foundation.org>,"David Hildenbrand (Red Hat)"
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179707255288.7.15968784572853284861.1855267367@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
 <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
 <179702693895.7.17627505963965946384.1854226271@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1855267370
X-SimpleLogin-Want-Signing: yes
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5BD8DC0010
X-Rspam-User:
X-Stat-Signature: oc36rfzfxyurm67oz4iyss8yt8htnbse
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797072556-753392
X-HE-Meta: U2FsdGVkX1/nh8ISF5f2Xpn+IHEGEUM269xgTG7R7UWZh3Uh8GxF/6VHkEJzfmoIDHJ7KiqM8FYyy8ZKx3b4yMuJWWmCOeAa5MvGv/VtST7pSWFLWKwKv3zHlXURcOR7zC9MnKjv/PZRP+Y8KVZ4RO7PJmCV1eNlUB/PXWNP/AwKxTK9+2d5hJvxzEhiXBUyOBApTRPbpQQsZHUSKyIe7kFLWH+dWI7KahuuUbkaiP3TfvcsVN1kVWhvevn8UdwcavICKWxdmSxLmU8YQ+7+X6qmhjV/nLy+6UQO7SkqQiMPbRyr+23/xBy8SblkYISla5Q7d0gAwXtDFl9pYlNvV5eFXtE0XwPo8J0nMptLD29wdrofsgangGVFCp9EvlOHEQ8SfdiOCyimtdPfz758HXzNeFwmEzVPglhArWcPCmrO6FQLdaeP5X3HpGYSMInR/jeVT6Bv1Uy+C8+qZ6XWaR0WK7PMb2U7oOTjcQyTTrRRAovxGfSXOBh2zi4pXGY2o92VEEbMB6hIdpLKMdDu5rZrppGilMbbPjDRLpd+qCsj0w++h7c7QHN6yIv9n2BAfCOCyg6AXlq5Yrzs9JgW8Kt+9MdiVRM4YU+UnsaM4FCM/9ydD/4hjDM184dLLDsiNPseZMvEDHfnVUQVVpcyYVjPqxph5lowIhzX+nasg9l2dOHhGaqXfZiBHAGmbUX2zOH1/5aEqjusSz6ZWcFwUfI+M3+edZWTUxS4b1EFCgIvycMg+auF0t5lIb+NlaX9JI3pHfuAXTJv+wX8OxDdZU2Jgk+xfLHA6ELVUefW8G56e/cptC0MIdGOl5Onai22ACotSTvIsYHhhbORSUeWKgfu/f4zPcyw8EjLgGJZoWhObsPBHJUzV5d7I4RW9LEUJ3A0gesDvVKNP+4NBUUOj1ABz3nePDWZwpj/hCMrr/wngqKAvUXLixVk1bvpLY9IkuMfwIOqSr4ORnCfs0x
 WkYJNfMq
 JrYg/WewzVan6L07JADLTmCJftmiSz7Br9DQWkDh7Qsn/k7dXnQyXOD/XGDEeZYr2hkcUqFcONg1QaP/aBpCaBDQF97Q5URPN2n+wtvhQDo0dwDcMmAZ3DJVDNCPO6eM4oF9q5vLMy9rD9+cECSg0DzC84bODjEj7u58c/ihSqtq4uplT6wiZ7Tc+6K/CNmX6obCpJ8KXWjdwCb0BR63/IkbHvlTUJcCh7ebIaFrfocxRX0pf+1Ywl2lJJ8l0rcdCzLxv7Qp0f6wVT83knI/D4ak1V4gDBU0IWR0Fx8CSHi6tQWCy0mi4PovM6sdTb3kymKzdRNir3thBBr0VTa5z/t5kQNBe9F5LBb8v7gvBJh8Q593MYDyA2HPF/HsMSN+s+ZpsqQduUkG8AZbpnEgJD4vAJFUkX/n2NV5jai1DaXvQdrdXRy16MYyHrUCD8jBDwmdLWpC5A722UpxFS85rOaUiOQTsgXBGMuEDhiby38pehOWoLi/+kLKhBakszC2m0MhM1ZhhK9qx2NsoN9prGRAABaLa4KgVNFlZT4ub5eULniRb9IFOPeE/x8LmD/zFyBIKvNgGQGhqY1iNxcNhEPRRLod/2W87xqAAEMLv9GVOqWVRa06vDl6GZjvV1/LLoJBxOjTkEKEOhgZPn9F1ojLBhVoKVnUK0g2tT5EiP80VCDvBfyEY1k0ScFVdsSoDtf/Q8BQ92tq5/OKihBp7CjDWHr9Y3H/qaiSf/uEn5sBFoQtJDcSTRNt62C926jbp4/Pj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > There's _something_ else in that setup causing this whole mess. I
> > have run 32-bit kernels under qemu with >=3D4GB of RAM all the time
> > without issues.
>=20
> Incus adds a bunch of virtio devices like virtio_net and virtio_scsi,
> which got mapped above the 4GB range causing them to fail, and the
> disk device not being present on the first boot after install.
>=20
> By the way, the installer worked fine since it boots the non-PAE
> kernel (but installs the PAE one).

I double-checked this to make sure I remember it correctly. Here's the
reproduction for Incus if anyone is interested (presumably works for
LXD too); versions tested are Incus 7.7, QEMU 11.1, SeaBIOS 1.17 (this
version probably the most important).

This assumes the daemon is already set up via incus admin init. The
Bookworm image can be found here:
https://cdimage.debian.org/cdimage/archive/12.15.0/i386/iso-cd/

incus create deb32 --vm --empty
incus config set deb32 security.csm=3Dtrue security.secureboot=3Dfalse limi=
ts.memory=3D4GiB
incus storage volume import default debian-12.15.0-i386-netinst.iso deb32is=
o --type=3Diso
incus config device add deb32 deb32iso disk pool=3Ddefault source=3Ddeb32is=
o boot.priority=3D10
incus start deb32 --console=3Dvga

After the installation finishes, it will fail to reboot into the
installed system due to the bug. If you want network working in the
installer, set limits.memory=3D2GiB and raise it to 4GiB once it's
installed (the installer is non-PAE and some devices will be disabled
otherwise, that's not this bug).



