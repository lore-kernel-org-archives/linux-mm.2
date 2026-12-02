Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8F56606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mmb3rTFw
Received: by kanga.kvack.org (Postfix)
	id F0D8B6B05F0; Wed,  2 Dec 2026 05:43:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE5526B063E; Wed,  2 Dec 2026 05:43:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD4F36B0641; Wed,  2 Dec 2026 05:43:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8F1A6B05F0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:43:11 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 435518023D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:43:11 +0000 (UTC)
X-FDA: 85498705782.27.BBE2721
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf02.hostedemail.com (Postfix) with ESMTP id D32EA80004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:43:08 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Mmb3rTFw;
	spf=pass (imf02.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796208189;
	b=dcZWG5y4WPvQVcxOCgX0I9DISapqJBrRFYjfb3OKUdlQPlRzOHkb22dsIEvZ4yKHUybRBl
	reSrgKgrQ8IEWXyaeNsH1irEY2mPTpE83wOjiyw6wFmM5kRbQNxRVMJsb2Ats6T27jqV0E
	laNXItHQDg79eMr5GPRUnpUaVMUSVxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796208189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XC3xKI8D/yTSz6CYERFKNf6wlJzJJaD2tFq1dJ7sARU=;
	b=U6cKLHFjYZKYCMi06bBp0e2oYurfAGluJ+ajbef7G8AR3JwV3I5DN4Q0VhYVU9Oaw+lbGp
	V6rpmFJ1iY6uKOyXTf1UAL5v3/XXrGiG2kgn0UDtCBiqe6w0L3QX2omVcMy5mtfMIxREDM
	k1nj/cn2YwJVmkMtCfY2yY+i7+ImaQw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=Mmb3rTFw;
	spf=pass (imf02.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796208188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XC3xKI8D/yTSz6CYERFKNf6wlJzJJaD2tFq1dJ7sARU=;
	b=Mmb3rTFwCLdaud4frvMrqTMjkjPzDNQUPUEC8IqOYDYUsDbj/A2IgZYHTKJRyyYa/KTZYt
	X3jyy/UQzH6WchCHLaD5azOEG0suTNMfJxTIkjwYTJyESiD5N4KUeTma6UP/k96AovjCcw
	d5jUMoQexovWm/99omJUZKr3jJ+taLA=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-76-Ow9pGo6gNyWsDCom9rinVA-1; Wed, 2 Dec 2026 10:43:06 +0000
X-MC-Unique: Ow9pGo6gNyWsDCom9rinVA-1
X-Mimecast-MFC-AGG-ID: Ow9pGo6gNyWsDCom9rinVA_1796208185
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso4142435f8f.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 02:43:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208185; x=1796812985;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XC3xKI8D/yTSz6CYERFKNf6wlJzJJaD2tFq1dJ7sARU=;
        b=V/hRwlfyBqc40D1lPa23o5dPV5h+Jbh9ILQAhS/Qu/EorC1LOAzBaTOJH66ho7p4Sy
         pz/e6ZgD7Uy/JWAXyFsvK+WMdzQdrPtiM7WGxPMAi13idYrAIpNLoGNQM774qGblFmWV
         9/6L2NB3NiSE+qPuOz2+CnMl3AX6W1esj2ZseaVjYa6LBC/8PYf4NEJajVm+fFau8bsp
         /APpvPKg1spDdG0oVqsTmk3JBjBhMgjqBTCinaCw3eY1O6/MLdo1o17pbvg9VlaC1Yp3
         63zlY5nAkjFeD5CCN9moQYOj5RWH91GCynYWI6GuJSga+gcNIzwkhelhTb4kL1pd6Lto
         mawA==
X-Forwarded-Encrypted: i=1; AL+hErFe7rwz8XBJkS3gnGfn0p9E+ja+JSZsh/0q5zCtQyK9D+E4fXqBOUdDEgbZhHrKNc16aqCnSfkkUA==@kvack.org
X-Gm-Message-State: APuU4Z81ctW7ornSKt49+IZpYiVdPloG59x1+P9IBkF/53AqLFhlSqCH
	FzVplNhlxsTDBB0GUggOXi16J6mzGjeOOvsFXJWNliqEyqfVD4fX/VWUO7of+tMfVriDu9eQCdb
	Khici9/ZNZcvzAZhhvFkRLPvcqIz/qBtvNQ5EfvWzx0xl8HCRCRNq
X-Gm-Gg: AZFdTZdT2F/f+QEAub+yM4zZtWC0U9dY31pdTtkKa+OdNXogkm3AyagzxXjkK1/ZbtT
	Y1F1rHvuHoTSFSFcdX9CnQ8ka1GQeRx95LIlDbivU55KbSoNZRMkArTSSDh7oELWQFLJbTKf0cm
	Xq/oZq8Yy90sRLYr0DMCg7HrDEFxqE+bGcPThB81+O8KLBrZHcf30ihcATPbAWP5qTPvVxcsWg5
	+hDUadwyXHr679XIHEDrvMEZ44xgCoPo8fe8Wqw7QoU54K4/T/QF31giEKsMslG4VjyxPZSf01v
	jfjcL/HwnbsC3saUKEgbSB5SXwJbxHVd1uahOigyJifQen8ez1w6dMDcHqDIQfN9GGhSa6RoHGZ
	Ld6PY4x3Yd2lA3lT1pWrLZHvL+0PtvsIs+y1/f+7N4/etMCwHlWa8QsnIfiUvLZZxCuCbzofu93
	SGiNlQmjwrgArPHtal2K1poWqXwc8/bKEtFw==
X-Received: by 2002:a05:6000:4617:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4abb30b83aamr77039350f8f.29.1796208184805;
        Wed, 02 Dec 2026 02:43:04 -0800 (PST)
X-Received: by 2002:a05:6000:4617:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4abb30b83aamr77039293f8f.29.1796208184267;
        Wed, 02 Dec 2026 02:43:04 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm73759572f8f.36.2026.12.02.02.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:43:03 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Andy Lutomirski <luto@kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, the arch/x86
 maintainers <x86@kernel.org>
Cc: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, "Peter Zijlstra (Intel)"
 <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Josh
 Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd
 Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul
 E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Steven
 Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, Sami
 Tolvanen <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>,
 Boqun Feng <boqun.feng@gmail.com>, Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Mel Gorman
 <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>, Masahiro
 Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
Date: Wed, 02 Dec 2026 11:43:01 +0100
Message-ID: <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5O8_JoyKdlGusxJNGrgPjsCJv9mq2fEVZIFj5hZeBLQ_1796208185
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: D32EA80004
X-Rspam-User:
X-Stat-Signature: 84oxiti9we96n4emtmz6q8qmksbnfxyx
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796208188-95932
X-HE-Meta: U2FsdGVkX18CI1+i36QpCoNUpI1VjJckH3VTMu4ImWNF6zdiktPvP8uEmh1egb5d8Ec+qHX9thSCYUO9GDdOY92OEUeJZR2KpM4Wm4H+OdwM/ApA8Kvz7H6ayifTIFRnI1R5nVzORSfUhNtGPLfAVaie4AOPjkbZIPzzKr+J1p5U9aLeJpTPjHYK7TrOCx1yQ6zrehED3C1TM9Kac+cq3iojAiJuM0G72R+W8ZXfnQGAbtV4Qw7YFFvrQyDxHcBB8hfErc1VCkzsQMpx+ngBUNdwPxLDamAjWjW3i3hOB0HPQxUlO9qlXHC7eoWRtsaHqVVE6p9W+eNC6CrW3oybOPnARqqGfYZdeFsFTSZVOZDhrCEKf2Z+pKpZJUz7e89grt2qEhVsd1N+6Kt3uuMVTb/tLG1V5l8V+rHDO9XwPo+6DiYxjtsAxnVf9qkmffMj7IrdB7a1f5Es8nVbNf+punlRBH0IeSza+r9stCF/8bmbZFFRs2v2bQuvvIrPQdTnQ4AMrO/SpoRU3O2lD5hxlD1TsYABVHrCXWZRdJ/ioXEFFgl1oROv3ZXM23G+oXuxx7iZBiBU1dgUrM5MmHDZksugaFMpeqdhpSZdLwaqT1vj3bg3SCRrs/fvnMU8fQxX57WxoGaPIdCJW9fY1ITecUvINYYORKW4UHi/nov3OR69rB+5+Cw3hhAzyGrKwdkyh+2JcIRlblvmgdBEPHOxWB9QzP88fCaXlZaSIhopff+SJrJG1UO4ZfjDdHJZ/+gk4Abo0s9XDXUND7Z3SFcocaBAeczVW5CL8sNiFj0awz94hIqMmN95E1hz6I0mNlNaaVEjZt2fJ9A51l55Pb4PzHs/Djgjrd4iqvGu/O/xgeQb9nk4E8KhyyvgLHnaCpE8amBUtCbBXEA2xBf1DmEpQIZp2Lsm7WQUVRIRLoiyneOjDiJObDsiXIJveREGYZfbfukAKNzjvH0U0WAt5pU
 zoa5nELK
 /S5DUeYb+C3VSJ/FerQT3uH7uzS0hKKWq8cc9KrzkRBxuDHPBoMiR3WDnA2Opx8+0SI8Pfc/HEUmfPPdthKw8SuHOVQA/5NBL9tc93oDg/PebshlETdAV1O4faP0lKRhGMljZbpvNNz6yllSIpCK5PLw15UDqB84U5PebchvDYwwv04dLNzOvHGpAuLpWVr+xzk5Lt17nmzVEPwqfHEtxxmraI+0bfmpd4l/0KL8xArrsU7HR64OZwvOLX/L36OIF2pXso9UBiuoaDN70nfg3DzYw+qfluRIf+ye8bxt/1ZfgrIt4Auu3fIweVHNnmkeLqw0MyCvfUqr4cMVOyPwQtz/eh/H843lstB5U7UTlHk5O0d1yrTUCS6OuEhkU9IbwAgWUIj0RDY9+v8PT0+llkqn8VriD9Wp0i2n0BNQMg2s0AFYsQyIVrMtphxJb57nTHdod3zZJuR7ZZk97BgYAI7DP4nftj60d0a4WGJupFfyVwAM2L659ubS4ZHbRQh5MdEhjONSy63VqWKMzp/oowO+W4V9v2xifbp1flreJQPQmaGwLGtV/urE5aYZYyTUVx4BYZvcRsblvDihBMksiHcjs+HjNS8qZUN9NqfrwzCq8a0Xy00VfH9+tkMORH8XTGheHDhOl1HJ37h3xEtATWhCOr5kNcfzYhzae
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/26 13:31, Andy Lutomirski wrote:
> On Tue, Dec 1, 2026, at 3:13 AM, Valentin Schneider wrote:
>
>>
>> Although now I would just not store anything and have a single,
>> always-run-at-entry catchup sequence (like the CR3 RMW).
>
> CR3 is slow.  Even SERIALIZE is probably pretty slow.
>

If we can get this enabled iff NOHZ_FULL is enabled & in use, then making
kernel entry a few times more expensive is fair game IMO.

