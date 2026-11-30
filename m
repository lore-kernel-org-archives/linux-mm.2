Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51F09606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=uSczdTJ2
Received: by kanga.kvack.org (Postfix)
	id 78C996B05B0; Sun, 29 Nov 2026 20:53:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73EAC6B05B1; Sun, 29 Nov 2026 20:53:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6536E6B05B2; Sun, 29 Nov 2026 20:53:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 466876B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:53:53 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CCB70A867B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:53:52 +0000 (UTC)
X-FDA: 85490114304.22.5F062E2
Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [207.54.83.18])
	by imf14.hostedemail.com (Postfix) with ESMTP id E3AC610000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:53:48 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=hitachi.com header.s=hitachi-com-20240118 header.b=uSczdTJ2;
	spf=pass (imf14.hostedemail.com: domain of takuo.koguchi.sw@hitachi.com designates 207.54.83.18 as permitted sender) smtp.mailfrom=takuo.koguchi.sw@hitachi.com;
	dmarc=pass (policy=quarantine) header.from=hitachi.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796003631;
	b=yqR5b+FyfJIcKLIWADrKVK3HwX3sznRseMCKSTTXg3mDUyFu7TEYvC2/JfWpQkoG0j++sT
	j+seiOGRPWbgashg1+RBNR+4Ia4L3mC0Oe/pb7aGVdcnKLMtTCXsW1k04ukoE0sEoZ/JFb
	NCuSRzCvKa7fuVD/5fUrkKoTQVJGH00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796003631;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d0VOfFtR4xDz+wzIceKC/NUyQQYHIwfrof5sgjTXHUs=;
	b=pXSYiDuwFFuTgEhZ0mCQoUbHBT35/t1wvLgcMSBDRkqKewbJA6SYkbPn09krXvVdmX5A7s
	zLN+eLKZxC7lWst2m9dXVoa6t/rQbmn/qWRJp/ymUxqlCJtFhnp2VdrN0xDlBkbU9fCY6z
	KTYpjv3K/BQpXQYfhUhsgpd/NSC5xSo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=hitachi.com header.s=hitachi-com-20240118 header.b=uSczdTJ2;
	spf=pass (imf14.hostedemail.com: domain of takuo.koguchi.sw@hitachi.com designates 207.54.83.18 as permitted sender) smtp.mailfrom=takuo.koguchi.sw@hitachi.com;
	dmarc=pass (policy=quarantine) header.from=hitachi.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1796003630;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d0VOfFtR4xDz+wzIceKC/NUyQQYHIwfrof5sgjTXHUs=;
  b=uSczdTJ27wbALTpSfavTQ+S6wPLPM4STOHWeS0/nzrApRipDlgnpCiLu
   yonvCaMj7GMDQoJ74Fu3zEemw52lpd29Dtb4F/eljE/ZviUOTxvQH9UW7
   hwnWAgcxV3KcljoS+wAKdc0cArU28DtjixSFXmacfrYgytPJd/AnYzefR
   Y=;
X-CSE-ConnectionGUID: TnTVHk0bTJCacY9L0TEspg==
X-CSE-MsgGUID: sacVV4miRFm2eJiYavZgew==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="23730721"
Received: from unknown (HELO mlsv1.hitachi.co.jp) ([20.18.96.99])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 01:53:44 +0000
Received: from mfgw12.hitachi.co.jp (unknown [10.178.97.249])
	by mlsv1.hitachi.co.jp (Postfix) with ESMTP id 9E9C1405C0F;
	Mon, 30 Nov 2026 10:53:42 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw12.hitachi.co.jp with ESMTP
	id XqaMxHHC59Y0LXqaMxFT3I; Mon, 30 Nov 2026 10:53:42 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: Harry Yoo <harry@kernel.org>
Cc: cip-dev@lists.cip-project.org,
	linux-rt-devel@lists.linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [PATCH] memcontrol: protect drain_local_stock() with get_cpu_var()
Date: Mon, 30 Nov 2026 11:15:08 +0900
Message-Id: <20261130021508.2135388-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <awb6bJ1-_8zeyTYQ@thinkstation>
References: <20261125043900.3618611-1-takuo.koguchi.sw@hitachi.com> <awb6bJ1-_8zeyTYQ@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E3AC610000C
X-Stat-Signature: dgucxe79hz4ehso6ye6xng4g3qywamos
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796003628-540401
X-HE-Meta: U2FsdGVkX19y77uCT3yapja130t7tOKP2t6FSQb40n7b/4jgzaheF+Ivmc77qQLFNdw8CuyMGbKGfUdyOEIHxA9/0iB6CQdWJ1YZlcn0qB9kvmHSBbXYFEIaK+7bo9LWTSrTNnIrshfPvUv8tSAGgFB30lNXzAacT0wkXqA0YN2ElaaGcYGLDuFFGP9KBos/ns23EIsmKDVSvq2LAypMguSCGom9fff3wzgYUxB36jQCnYXHFeYuwwiQ1kYfxjkHr37xeLGZhbNPwVEFs/0XzCEBf/ZdFogWydvgieYOaAMUbrmUUsdSd+5wcqUCk8amqkPGl5DvN8Xp5LfyVmWtk4mvCSWHyHEIsmDXHo5DuNIBuejGjzzGyVWHRDtvU/eZVkGlyd3rv+matTSRUYWt0PLSvlibUbviQ16cazgjhf2qVwE+hBxa/T0YyaXSuaqTRQaqy8x5faCPLUIb0FWgnP7EmEE9kC10Gy6qcdPg9DMcxdau33BTJgJgkvHUjgQFIGBmn+b2z2ZfNV330Uxm0wCcbGsDEcoIPfRJCNcT4tyqycyZbHANMkLjXUPO+HYzcnrlwyEbMKNye1r2YJKQRH5SJjRuezp1T2FuOoSw1EGGiywCvngsCKNgpdlEr/T+2SsPwTrD0Zh6/UoDEDBF/VBRJwbXlN4nK5+MtI+td+FygKPImwR302hpM0cHPCR4/xfoNXtvR6QTMSh8MuHIwhnXnM2ftxqAJRv0Eaa4goqceQIkCtz+gnYYkujG6oxlOdU2lTJfB3f6PmJpSMt6i9Tl5EPR3BND/YO5KPmfAjuU7oQVmx0RiogFJe0cZgKT3GOwGm3xZZus5QP9X5fezX7z3Cp8pSLIqtLdvxMYZ14S1wvEgHMNDTfYLLqSXcPNkRMaU0+w5mlSKEC+/Z6po2Xbgt5bIP6YpfLsDOUbGM36kRQZ7nrrFNnyhCXyXCO7ArWqhh69FWLEsqun+A2
 mT4kcf3u
 QVZigDdGOsApu6H41tx8BQVbw5bEydbb7ZewcTJ5IZE5Emau70rrG1BJpwMBpVSMjxiFWC841tNc6DgY8019odDha5XS3Nzf0UeqyjiYRGKwnN7ocay1g7tzPTKY5pNy+g5XqltYorToOSOT7QW2DYSpacq7TCMWgtcMNnjHtM5jEezHCAY6J0vMTWzkg4/ROmtHWkCU9DmtKRTHioVbLfHYBv5KNgM0JrvanEXzWt7YJsEer2qeNNxDfnZR8zSVD1+21UCsqor+uxo/tnQtxwPglRadilMkvfVTP32Zw9gcu6kfzfv+IFZAq0qbb8Dexrm33cLCD5RR7+vTUq9ulUG1I2Vct9erfLhISH0ovbG6tkRWvVrbWRX7UIRz1NHhs/Rzmgfrp1YjJ3zpPSbUYk/Axwb7m+CU5mtkAka4Jwa89IqnNz65TQWwDCnSKlvZAxaO7K4KIr5AGMnPgHMzsMc3L0mCl90gOtY+6qOOlumxxDkVHBreVtMohH3Tkc8MCYKvYC1d/QDXVodpv2tnwQbu1tHTWxJcJYWBp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

> This doesn't look like a patch for the latest mainline.
> Which kernel version is it based onto?

Sorry, I should have put that in the subject. It is against
linux-4.4.y-cip-rt, v4.4.302-cip115-rt63 (4550c560d01f).

Mainline and v4.19-rt are not affected: there drain_local_stock() runs
with interrupts disabled since db2ba40c277d (v4.8). In 4.4-rt only
get_cpu_light() protects it (6026be2f750c), which disables migration
but not preemption (on !CONFIG_SMP it is just barrier()). We reproduced
the problem on 4.4.62-rt73, v4.4.302-rt232 and v4.4.302-cip115-rt63
(ARM, !SMP, PREEMPT_RT_FULL). With the patch, our reproducer shows no
drift on v4.4.302-cip115-rt63.

I will send a v2 tagged [PATCH 4.4.y-cip-rt] with a changelog that
explains the race, and answer Sebastian in that thread.

Thanks,
Takuo

