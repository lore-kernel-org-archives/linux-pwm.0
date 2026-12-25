Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=4.193.249.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191761;
	b=PwWcqhx+XKNe0JdyP8ZjFgJInfyil8n/BGumeTMEBPoReeUZbi/FImhuYl9prqMl8a/w
	 Qq3fc16E16wYUOVcFqqBsXQJWSVl/BnrYP60KcVHl5kj2AQfi+j6D5i7ts3O0cBe9qZz5
	 QJTmFD5pttWEcQyjvyZNnRO4dloX6Y/wwZjU9xhF01pInKBDRZlrSeIdz+OmiXhVQu9w3
	 yw/jyHPR4oZHcFBOCFEdAPQleTDVkmGiip9oiONt+pT2EfFlxo+ZmVH+b0tj8nNKJwcIu
	 ojLituxw2xd5Zed98OpnXWa5qz+TT3V/Wudcpx5aE28uXv8MP9Zyj8EXp6eTDO7la5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191761;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=84M5NXEv3eEgWngy09GKCKu787ZINQ/XXTxYp8uyTmg=;
	b=ykjR0IGnQjU7GDrK8jDA245Bcg06l7wVvj9MJQVYeHI6km8XAKAbfXogqwuRIGSgmSDq
	 fx76zXwwibXWY2gm+MTrz8ammiB2dCrJkuA0z6StHGO4VmYI5aMfcdajthOW/R3Ugq64l
	 tP70Nwx1PO9mmD0OFNzSjA0npLdVWF0TcVHbmGnK4iP5nHRBjhILARe3qlduyiSLXUGZv
	 6aCfwqUrLVn/w7YDxTh5nrhPDDTWwh69tzN16ErgvbKDMLXS3onmaBdoO2QzZwW7bYu4w
	 iUc5fy6Abxx1bNJG0F1momnkweptD929kM/SjfnmLoppT6SJ1ufQxNOmO/TlizawNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=fIvkxnFn;
	arc=none smtp.remote-ip=4.193.249.245
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [4.193.249.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4FEA606A681;
	Fri, 25 Dec 2026 09:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FEA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=fIvkxnFn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=84M5NXEv3eEgWngy09GKCKu787ZINQ/XXTxYp8uyTmg=; b=fIvkxnFnXCQx8
	ZWvOl1rIoiZbx6WVjIvzzy2OfInY2AXUvbg+eEnjDNwAZtOlvqefOTnS6/Q32s0K
	phjZMFRP/N7Qv8sHEV7oL0tzVaZUav2DNs6lsOlDREQDm9DHBX0wEJO3JjuuSlHX
	u2vM4jRxZfh+S/iBQ9JU8ZNOdqxOmY=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app1 (Coremail) with SMTP id TAJkCgBHNeR0Oi5rvCQGAA--.22311S2;
	Fri, 25 Dec 2026 17:42:13 +0800 (CST)
From: dongxuyang@eswincomputing.com
To: ukleinek@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	ben-linux@fluff.org,
	p.zabel@pengutronix.de,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ben.dooks@codethink.co.uk
Cc: ningyu@eswincomputing.com,
	linmin@eswincomputing.com,
	xuxiang@eswincomputing.com,
	wangguosheng@eswincomputing.com,
	pinkesh.vaghela@einfochips.com,
	dongxuyang@eswincomputing.com
Subject: [PATCH v15 0/8] Update designware pwm driver
Date: Fri, 25 Dec 2026 17:42:04 +0800
Message-ID: <20261225094204.281-1-dongxuyang@eswincomputing.com>
X-Mailer: git-send-email 2.55.0.windows.4
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:TAJkCgBHNeR0Oi5rvCQGAA--.22311S2
X-Coremail-Antispam: 1UD129KBjvAXoW3Kr4fWF43Xw1UWw45uF4xXrb_yoW8Ar4kXo
	Wxu3y8Xw1UKry5Gwn2kF47CFW3W392gr1fX3yUWr4DJFyDXFn3Jw1Fgw4UXa43ta4Uta9x
	Zr47urZ7u3W3J3Wfn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYN7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E6xAIw20EY4v20xva
	j40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7M4kE6xkIj40Ew7xC0wCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE-syl42
	xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4U
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUbpVbPUUUUU==
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

There is already a patch [1] for the DesignWare PWM driver,
which is posted by Ben and still under review.
Based on this patch, this series is a continuation of [1]
to add support for IP versions 2.11a and later, which
includes support for "Pulse Width Modulation with 0%
and 100% Duty Cycle".

Supported chips:
ESWIN EIC7700 series SoC.

Test:
Tested this patch on the Sifive HiFive Premier P550 (which uses the EIC7700
SoC) with this series applied to the ESWIN BSP tree and CONFIG_PWM_DEBUG=y:
PWM output (incl. 0% and 100% duty cycle and inversed polarity), runtime
PM and system suspend/resume.

[1] https://lore.kernel.org/lkml/20230907161242.67190-1-ben.dooks@codethink.co.uk/

Updates:
  Changes in v15:
  - The clocksource patches (4/5 and 5/5 of v14) are sent as a separate
    series, there is no dependency between the two.
  - YAML:
    - Add 'Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>'
      for patch 2.
    - Rename snps,pwm-number to npwm (Uwe), see patch 3. The old
      property had neither users in the kernel tree nor a driver
      evaluating it.
  - Driver:
    - Split the driver patch (Uwe), see patches 4 to 8.
    - Implement the waveform callbacks instead of .apply() and
      .get_state(). Drop the emulation of normal polarity and the
      polarity cached in software (Uwe). The waveform is described
      relative to the rising edge (duty_offset_ns = 0), so a state with
      normal polarity can be applied.
    - Move the detection of the 0%/100% duty cycle mode to
      pwm-dwc-core.c (Uwe). Only the OF driver calls it; the PCI driver
      is left unchanged, as it isn't known whether the IP integrated
      there provides this mode.
    - Determine the number of channels from the npwm property and pass
      it to devm_pwmchip_alloc() instead of modifying chip->npwm in the
      bus driver (Uwe). Without the property, all 8 channels are
      registered, as before.
    - Enable the clocks before calling clk_get_rate(). The rate is
      locked with devm_clk_rate_exclusive_get(), so it is only read
      once (Uwe). The clocks are enabled and disabled by the driver
      itself instead of using devm_clk_get_enabled(), as they are
      gated by runtime PM and must not be disabled again on removal
      after a failed runtime resume.
    - Rework runtime PM in probe: the device is marked active with one
      reference for probe and one per enabled channel; the clocks are
      only gated by the runtime suspend callback. This drops the
      IS_ENABLED(CONFIG_PM) special cases and the context saving in
      probe (Uwe).
    - Count the enabled channels instead of storing their control
      registers (Uwe). The loop cannot stop at the first enabled channel
      because the count is needed to take one runtime PM reference per
      enabled channel.
    - Restore a timer in runtime resume following the sequence given by
      the specification: disable it, program the load counts and only
      then enable it with a separate write (Sashiko review of v14).
    - Drop the unused DEFAULT_SYMBOL_NAMESPACE, start error messages
      with a capital letter, drop two empty lines (Uwe).

  - Link to v14: https://lore.kernel.org/all/20260730111425.1680-1-dongxuyang@eswincomputing.com/

  Changes in v14:
  - YAML:
    - Add 'Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>'
      for patch 1.
    - Drop minItems of reset-names property.
    - Add the resets and reset-names properties and restrictions for
      other compatible strings.
  - Driver:
    - Remove MODULE_ALIAS() (Sashiko review of v13).
    - Update the commit and comments for reset.
      The exclusive reset references must be retained for the lifetime of
      the timer: the hardware keeps running after init, and holding the
      references keeps the resets deasserted, preventing other devices on
      the bus from re-asserting them (Sashiko review of v13).

  - Link to v13: https://lore.kernel.org/all/20260724084153.1473-1-dongxuyang@eswincomputing.com/

  Changes in v13:
  - YAML:
    - Dropped Conor's Acked-by due to significant schema changes for
      patch 1 and 2.
    - Add 'Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>'
      for patch 4.
    - Add a reset-names property in snps,dw-apb-timers-pwm2.yaml.
    - Add description "Combined APB interface and timer logic reset"
      for the eswin,eic7700-pwm resets property, because the single
      entry is the combined interface bus and timer logic reset.
    - Mark reset-names as not applicable (reset-names: false) for
      this compatible, since there is only one reset.
  - Driver:
    - Remove the structure 'dwc_pwm_plat_data', because it is not needed
      to distinguish whether to support resets.
    - Drop reset_required and use
      devm_reset_control_array_get_optional_exclusive().
    - Replace dev_err() with dev_err_probe() in the probe function.
    - Add patch 5 for dw_apb_timer_of.c. Replace of_reset_control_get()
      with of_reset_control_array_get_optional_exclusive() to get both
      resets from the device tree (Sashiko review of v12).

  - Link to v12: https://lore.kernel.org/all/20260721120757.1134-1-dongxuyang@eswincomputing.com/

  Changes in v12:
  - YAML:
    - Update snps,dw-apb-timer binding to allow up to two reset lines
      (Sashiko review of v11).
  - Driver:
    - Update the boundary check to match hardware specification.
      Check the low and high boundary no more than 1 << 32
      (Sashiko review of v11).
    - Replace "dwc->feature" with "ctrl" in dwc_pwm_get_state().
      Check DWC_TIM_CTRL_0N100PWM_EN bit from the hardware control
      register to determine the actual timing formula in use
      (Sashiko review of v11).
    - Save the initial hardware state into dwc->ctx in probe() before
      clocks are gated (Sashiko review of v11).

  - Link to v11: https://lore.kernel.org/all/20260709081337.2022-1-dongxuyang@eswincomputing.com/

  Changes in v11:
  - YAML:
    - The timer binding does not need to be updated
      (Sashiko review of v10).
  - Driver:
    - Mask the interrupt by setting the DWC_TIM_CTRL_INT_MASK bit
      (Sashiko review of v10).
    - Call pm_runtime_disable() before manually rolling back the clock
      state (Sashiko review of v10).
      Drop pm_runtime_resume_and_get() and pm_runtime_put_sync(). Access
      registers and disable clocks only in the resumed state.
    - Remove reset assert in remove function, as disabling PM and clocks
      prevents further operation (Sashiko review of v10).

  - Link to v10: https://lore.kernel.org/all/20260703093308.482-1-dongxuyang@eswincomputing.com/

  Changes in v10:
  - Driver:
    - Do not add a dependency on PM. Additionally, the issues below will
      be fixed to ensure compatibility with and without PM support
      (Sashiko review of v9).
    - Note that writes to dwc->clk_rate in apply()/get_state() cannot race
      due to PWM core's chip->nonatomic_lock (Sashiko review of v9).
    - Fix __dwc_pwm_configure_timer() precision loss from dual rounding
      (compute period_cyc once); reject sub-clock-cycle periods in 0N100
      mode (add !period_cyc check to avoid writing 0 to LD_CNT/LD_CNT2).
    - dwc_pwm_get_state():
      Fix pm_runtime_resume_and_get() error check to use 'if (ret < 0)' to
      allow stub return value 1 when CONFIG_PM=n.
    - Deassert reset before reading MMIO in probe() to avoid bus stalls on
      SoCs that leave the block in reset (Sashiko review of v9).
    - Keep clocks enabled when CONFIG_PM=n.
      Condition the clock gating on IS_ENABLED(CONFIG_PM)
      (Sashiko review of v9).
    - Move register save/restore into runtime PM callbacks.
      Replace legacy suspend/resume with pm_runtime_force_suspend()/resume()
      to properly manage the generic power domain.

  - Link to v9: https://lore.kernel.org/all/20260701004139.347-1-dongxuyang@eswincomputing.com/

  Changes in v9:
  - YAML:
    - Add 'Acked-by: Conor Dooley <conor.dooley@microchip.com>' for
      patch 1 and 2.
  - Driver:
    - __dwc_pwm_configure_timer():
      reads state->polarity and swaps registers:
      NORMAL (active-high): duty_cycle to DWC_TIM_LD_CNT2 (HIGH),
      remainder to DWC_TIM_LD_CNT (LOW)
      INVERSED (active-low): duty_cycle to DWC_TIM_LD_CNT (LOW),
      remainder to DWC_TIM_LD_CNT2 (HIGH)
      Applies to both 0N100 and classic paths.
      dwc_pwm_apply():
      removed -EINVAL polarity guard; both polarities accepted.
      dwc_pwm_get_state():
      reconstructs polarity from pwm->state.polarity (last apply() value);
      initial read zero-initialized to PWM_POLARITY_NORMAL; decode mirrors
      apply() swap logic for consistent round-trip (Sashiko review of v8).
    - Replace pm_runtime_get_sync() with pm_runtime_resume_and_get() in
      dwc_pwm_apply() and add error checking (Sashiko review of v8).
    - Add a non-zero check for clk_rate in dwc_pwm_get_state().
      Add a non-zero check for dwc->clk_rate in probe (Sashiko review of v8).
    - When pwm_en is true, adding 'goto disable_clk;'. When pwm_en is false,
      return early from pm_disable without falling through to disable_clk.
      (Sashiko review of v8).
    - Replace pm_runtime_get_sync() with pm_runtime_resume_and_get() in
      dwc_pwm_plat_remove() and add error checking.
      On failure, skip register reads and pm_runtime_put_sync()
      (Sashiko review of v8).
    - Remove the -EBUSY check in dwc_pwm_suspend() and save all contexts
      (Sashiko review of v8).
    - Replace pm_runtime_get_sync() with pm_runtime_resume_and_get() in
      dwc_pwm_resume() (Sashiko review of v8).

  - Link to v8: https://lore.kernel.org/all/20260623071329.2034-1-dongxuyang@eswincomputing.com/

  Changes in v8:
  - YAML:
    - Split the v7 binding into two patches.
      Patch 1 explains why to add the resets property.
      Patch 2 adds the eswin compatible string and specified reset.
  - Driver:
    - Use mul_u64_u64_div_u64() to safely scale the values and avoid
      64-bit multiplication overflow in __dwc_pwm_configure_timer()
      and dwc_pwm_get_state().
      Add the include for linux/math64.h (Sashiko review of v7).
    - Keep the current usage of pwm->args.polarity until a better solution
      is available.
    - Use pm_runtime_resume_and_get() in dwc_pwm_get_state() instead of
      pm_runtime_get_sync(), so that register access is skipped if the
      device fails to resume (Sashiko review of v7).
    - Replace devm_pwmchip_add() with pwmchip_add() and move it after
      pm_runtime_enable(), so that the PWM chip is registered only after
      runtime PM has been fully initialized (Sashiko review of v7).
    - Remove the reset_assert label and reset_control_assert()
      (Sashiko review of v7).
    - Remove the pm_runtime_status_suspended() check and unconditionally
      use pm_runtime_get_sync() instead (Sashiko review of v7).
    - Remove  the pwm_en flag, but keep the pm_runtime_put_noidle() call
      (Sashiko review of v7; see email for explanation)
    - Use pm_runtime_status_suspended() to check the runtime PM status.
      If the device is not suspended (i.e., active), call
      clk_disable_unprepare(). If it is suspended, skip this block
      (Sashiko review of v7).
    - Use an explicit pwmchip_remove() as the first step of .remove(),
      instead of relying on devm_pwmchip_add() to unregister the chip
      after .remove() returns. This prevents the hardware teardown that
      follows from racing against a still-registered chip
      (Sashiko review of v7).
    - Add a check for dwc->rst before asserting reset in the remove path
      (Sashiko review of v7).
    - Drop the return value check from pm_runtime_put_sync()
      (Sashiko review of v7).

  - Link to v7: https://lore.kernel.org/all/20260605082242.1541-1-dongxuyang@eswincomputing.com/

  Changes in v7:
  - YAML:
    - Dropped Conor's Acked-by due to significant schema changes.
    - Rename patch 1 from "dt-bindings: pwm: dwc: add optional reset" to
      "dt-bindings: pwm: dwc: Add eswin compatible and resets property".
    - Update the commit message to explain why the EIC7700 supports only
      one reset.
    - Add constraints 'minItems: 1' and 'maxItems: 1' for the 'resets'
      property of eswin,eic7700-pwm.
    - Add an example for eswin,eic7700-pwm.

  - Link to v6: https://lore.kernel.org/all/20260424094529.1691-1-dongxuyang@eswincomputing.com/

  Changes in v6:
  - YAML:
    - Drop properties resets and its items description for eswin,eic7700-pwm.

  - Link to v5: https://lore.kernel.org/all/20260423083644.1168-1-dongxuyang@eswincomputing.com/

  Changes in v5:
  - YAML:
    - Add 'eswin,eic7700-pwm' compatible string.
    - Add the items description for the resets property and set minItems to 1.
    - Require resets property with exactly 1 reset for eswin,eic7700-pwm
      compatible.
  - Driver:
    - Add support for 'eswin,eic7700-pwm' compatible.
    - Add structure dwc_pwm_plat_data to manage the API for obtaining resets.

  - Link to v4: https://lore.kernel.org/all/20260415094908.1539-1-dongxuyang@eswincomputing.com/

  Changes in v4:
  - YAML:
    - Change maxItems from 1 to 2. As there is a corresponding reset signal
      for each clock domain, the effective maxItems of the resets property
      is set to 2.
    - Update the YAML commit message to describe the hardware.
  - Driver:
    - Replace devm_reset_control_get_optional_exclusive() with
      devm_reset_control_array_get_optional_exclusive(). Since the number
      of reset signals has increased from one to two, we need to use the
      array API to acquire them.

  - Link to v3: https://lore.kernel.org/all/20260402091718.1608-1-dongxuyang@eswincomputing.com/

  Changes in v3:
  - YAML:
    - Added a clear justification for the optional resets property. It is
      required to support proper controller initialization when no PWM
      channel is active at boot time, while allowing the driver to skip
      reset deassertion if any channel is already enabled.
  - Driver:
    - Update the boundary value check of tmp in __dwc_pwm_configure_timer()
      for DWC_TIM_CTRL_0N100PWM_EN.
    - Replace 'sizeof(struct dwc_pwm_drvdata)' with
      'struct_size(data, chips, 1)'.
    - Drop devm_clk_get_enabled() in favor of devm_clk_get() with explicit
      clk_prepare_enable() and clk_disable_unprepare() allowing runtime PM
      to manage clock state.
    - Replace devm_reset_control_get_optional_exclusive_deasserted() with
      devm_reset_control_get_optional_exclusive() and issue a full reset via
      reset_control_reset() only when no PWM channel is active at probe time.
    - Detect bootloader-enabled PWM channels by reading the enable bit, and
      initialize runtime PM as active for those channels by calling
      pm_runtime_set_active() and pm_runtime_get_noresume().
    - Remove autosuspend as it is not required for this driver.
    - Use explicit pm_runtime_enable() and pm_runtime_disable() instead of
      the managed devm_pm_runtime_enable() variant to ensure correct cleanup.
    - On device removal, recheck the channel enable status. If any channel
      remains active, call pm_runtime_put_noidle() before disabling clocks
      via clk_disable_unprepare().
      Resume device before register access during removal if it is runtime
      suspended, and re-suspend it afterward.
    - If device is suspended, resume it before register access during system
      resume/suspend.
    - Use pm_ptr() instead of pm_sleep_ptr() for correct PM operation.

  - Link to v2: https://lore.kernel.org/all/20260306093000.2065-1-dongxuyang@eswincomputing.com/

  Changes in v2:
  - YAML:
    - Remove eswin,eic7700-pwm.yaml. Use snps,dw-apb-timers-pwm2.yaml.
      The description in snps,dw-apb-timers-pwm2.yaml is better.
    - Add the resets property as optional, as defined in the databook.
    - Remove snps,pwm-full-range-enable as no additional property is needed.
  - Driver:
    - Change the file from pwm-dwc-eic7700.c to pwm-dwc-of.c from [1].
    - Define DWC_TIM_VERSION_ID_2_11A 2.11a as the baseline version.
    - Enable the 0% and 100% duty cycle mode by setting dwc->feature if
      the version read from the TIMERS_COMP_VERSION register is later
      than or equal to DWC_TIM_VERSION_ID_2_11A.
    - Use the DIV_ROUND_UP_ULL() to calculate width in the .apply and
      .get_state.
    - Additionally, Power Management (PM) support has been added to the
      pwm-dwc-of.c driver.
    - Drop the headers that are not used.
    - Use devm_clk_get_enabled() instead of devm_clk_get().
    - Drop of_match_ptr.
    - Fix build error with 1ULL << 32.
      Reported-by: kernel test robot <lkp@intel.com>
      Closes: https://lore.kernel.org/oe-kbuild-all/202512061720.j31AsgM7-lkp@intel.com/

  - Link to v1: https://lore.kernel.org/all/20251205090411.1388-1-dongxuyang@eswincomputing.com/
  - Link to v9: https://lore.kernel.org/lkml/20230907161242.67190-1-ben.dooks@codethink.co.uk/

Xuyang Dong (8):
  dt-bindings: pwm: dwc: Document optional resets property
  dt-bindings: pwm: dwc: Add eswin compatible
  dt-bindings: pwm: dwc: Rename snps,pwm-number to npwm
  pwm: dwc: Convert to waveform callbacks
  pwm: dwc: Add 0% and 100% duty cycle support
  pwm: dwc: Track the input clock rate instead of its period
  pwm: dwc: Read the channel count from the npwm property
  pwm: dwc: Add of/platform support

 .../bindings/pwm/snps,dw-apb-timers-pwm2.yaml |  52 ++-
 drivers/pwm/Kconfig                           |  12 +
 drivers/pwm/Makefile                          |   1 +
 drivers/pwm/pwm-dwc-core.c                    | 350 +++++++++++++-----
 drivers/pwm/pwm-dwc-of.c                      | 274 ++++++++++++++
 drivers/pwm/pwm-dwc.h                         |  16 +-
 6 files changed, 608 insertions(+), 97 deletions(-)
 create mode 100644 drivers/pwm/pwm-dwc-of.c

--
2.34.1

